import Foundation

struct Message {
    let role: String
    let content: String
    var isLoading: Bool = false
}

struct MistralRequest: Codable {
    let model: String
    let messages: [AIMessage]
}

struct MistralResponse: Codable {
    let choices: [Choice]
}

struct Choice: Codable {
    let message: AIMessage
}

struct AIMessage: Codable {
    let role: String
    let content: String
}

class AIChatViewModel {
    var messagesAI: [Message] = []
    var onMessagesUpdated: ((Bool) -> Void)?
    let systemPrompt = "AIBot.systemPrompt".localized()

    func sendMessage(_ text: String) {
        // Продолжить отправку сообщения
        let userMessage = Message(role: "user", content: text)
        messagesAI.append(userMessage)
        onMessagesUpdated?(true)  // Обновляем UI
        
        // Получаем количество запросов и дату последнего запроса
        let requestCount = UserDefaults.standard.integer(forKey: "requestCount")
        let lastRequestDate = UserDefaults.standard.object(forKey: "lastRequestDate") as? Date ?? Date.distantPast
        
        if requestCount >= 3 && Date().timeIntervalSince(lastRequestDate) < 86400 {
            guard
                SubsManager.shared.checkOneDayLimitAfterFreeTrial() || SubsManager.shared.getSubscriptionStatus()
            else {
                // Если 24 часа не прошли, информируем пользователя о ограничении
                print("You have reached the limit for today. Please subscribe to continue.")
                messagesAI.append(Message(role: "assistant", content: "AIBot.Limit".localized()))
                onMessagesUpdated?(false)
                return
            }
        }
        
        // Если 3 запроса сделаны, сбрасываем счетчик, иначе увеличиваем его
        if requestCount >= 3 || Date().timeIntervalSince(lastRequestDate) >= 86400 {
            UserDefaults.standard.set(1, forKey: "requestCount") // Сброс счетчика
            UserDefaults.standard.set(Date(), forKey: "lastRequestDate") // Обновляем дату последнего запроса
        } else {
            UserDefaults.standard.set(requestCount + 1, forKey: "requestCount")
        }
        
        messagesAI.append(Message(role: "assistant", content: "", isLoading: true))
        onMessagesUpdated?(true)  // Обновляем UI

        fetchAIResponse(userMessage: text, systemPrompt: systemPrompt) { [weak self] response in
            guard let self = self, let responseText = response else { return }
            
            let aiMessage = Message(role: "assistant", content: responseText)
            
            self.messagesAI[self.messagesAI.count - 1] = aiMessage
            DispatchQueue.main.async {
                self.onMessagesUpdated?(true) // Обновляем UI после ответа
            }
        }
    }
    
    func sendFirstMessage() {
        let systemPromptFirst = "AIBot.systemPromptFirst".localized()
        let textFirst = "AIBot.TextFirst".localized()

        fetchAIResponse(userMessage: textFirst, systemPrompt: systemPromptFirst) { [weak self] response in
            guard let self = self, let responseText = response else { return }
            
            let aiMessage = Message(role: "assistant", content: responseText)

            self.messagesAI.append(aiMessage)
            DispatchQueue.main.async {
                self.onMessagesUpdated?(true) // Обновляем UI после ответа
            }
        }
    }
    
    func fetchAIResponse(userMessage: String, systemPrompt: String, completion: @escaping (String?) -> Void) {
        let url = URL(string: "https://api.mistral.ai/v1/chat/completions")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(getAPIKey())", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")

        let body = MistralRequest(
            model: "mistral-tiny",
            messages: [
                AIMessage(role: "system", content: systemPrompt), // Сначала задаём инструкцию
                AIMessage(role: "user", content: userMessage),    // Затем сообщение пользователя
            ]
        )
        
        request.httpBody = try? JSONEncoder().encode(body)

        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data, error == nil else {
                print("Ошибка сети: \(error?.localizedDescription ?? "неизвестная")")
                completion(nil)
                return
            }

            do {
                let result = try JSONDecoder().decode(MistralResponse.self, from: data)
                completion(result.choices.first?.message.content)
            } catch {
                print("Ошибка декодирования JSON: \(error)")
                completion(nil)
            }
        }.resume()
    }

    func getAPIKey() -> String {
        return Bundle.main.object(forInfoDictionaryKey: "API_KEY") as? String ?? ""
    }
}
