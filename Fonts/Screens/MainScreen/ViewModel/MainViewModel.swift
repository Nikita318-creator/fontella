//
//  MainViewModel.swift
//  Fonts
//
//  Created by Mikita on 9.01.25.
//

import UIKit

class MainViewModel {
    
    var curentFontNumber: Int = 0
    var curentFontsSet: [String] {
        guard allFontsSets.indices.contains(curentFontNumber) else {
            return fontSet
        }
        
        return allFontsSets[curentFontNumber]
    }
    
    var proSets: [Int] = [
        2, 4, 6, 7, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30
    ]

    lazy var allFontsSets = [
        fontSet,
        fontSet1,
        fontSet0,
        fontSet2,
        fontSet3,
        fontSet4,
//        fontSet5,
        fontSet6,
        fontSet7,
        fontSet8,
        fontSet9,
        fontSet10,
        fontSet11,
//        fontSet12,
        fontSet13,
        fontSet14,
        fontSet15,
        fontSet16,
//        fontSet17,
        fontSet18,
//        fontSet19,
//        fontSet20,
//        fontSet21,
//        fontSet22,
        fontSet23,
//        fontSet24,
        fontSet25,
        fontSet26,
//        fontSet27,
        fontSet28
    ]
    
    let imageNames = [
        "a.png",
        "a1.png",
        "a0.png",
        "a2.png",
        "a3.png",
        "a4.png",
//        "a5.png",
        "a6.png",
        "a7.png",
        "a8.png",
        "a9.png",
        "a10.png",
        "a11.png",
//        "a12.png",
        "a13.png",
        "a14.png",
        "a15.png",
        "a16.png",
//        "a17.png",
        "a18.png",
//        "a19.png",
//        "a20.png",
//        "a21.png",
//        "a22.png",
        "a23.png",
//        "a24.png",
        "a25.png",
        "a26.png",
//        "a27.png",
        "a28.png"
    ]
    
    let characterMap: [Character: Character] = [
        "a": "a", "ä": "a", "à": "a", "á": "a", "â": "a", "ã": "a", "å": "a", "æ": "a",
        "b": "b",
        "c": "c", "ç": "c", "č": "c",
        "d": "d", "ð": "d",
        "e": "e", "è": "e", "é": "e", "ê": "e", "ë": "e", "ę": "e",
        "f": "f",
        "g": "g",
        "h": "h",
        "i": "i", "ì": "i", "í": "i", "î": "i", "ï": "i",
        "j": "j",
        "k": "k",
        "l": "l", "ł": "l",
        "m": "m",
        "n": "n", "ñ": "n", "ń": "n",
        "o": "o", "ò": "o", "ó": "o", "ô": "o", "õ": "o", "ö": "o", "ø": "o",
        "p": "p",
        "q": "q",
        "r": "r",
        "s": "s", "ß": "s", "š": "s", "ś": "s",
        "t": "t", "þ": "t",
        "u": "u", "ù": "u", "ú": "u", "û": "u", "ü": "u",
        "v": "v",
        "w": "w",
        "x": "x",
        "y": "y", "ÿ": "y",
        "z": "z", "ž": "z", "ź": "z", "ż": "z",
        " ": " "
    ]

    // MARK: - FontsSets
    
    var fontSet: [String] = [
        "a.png",
        "b.png",
        "c.png",
        "d.png",
        "e.png",
        "f.png",
        "g.png",
        "h.png",
        "i.png",
        "j.png",
        "k.png",
        "l.png",
        "m.png",
        "n.png",
        "o.png",
        "p.png",
        "q.png",
        "r.png",
        "s.png",
        "t.png",
        "u.png",
        "v.png",
        "w.png",
        "x.png",
        "y.png",
        "z.png"
    ]

    var fontSet0: [String] = [
        "a0.png",
        "b0.png",
        "c0.png",
        "d0.png",
        "e0.png",
        "f0.png",
        "g0.png",
        "h0.png",
        "i0.png",
        "j0.png",
        "k0.png",
        "l0.png",
        "m0.png",
        "n0.png",
        "o0.png",
        "p0.png",
        "q0.png",
        "r0.png",
        "s0.png",
        "t0.png",
        "u0.png",
        "v0.png",
        "w0.png",
        "x0.png",
        "y0.png",
        "z0.png"
    ]
 
    var fontSet1: [String] = [
        "a1.png",
        "b1.png",
        "c1.png",
        "d1.png",
        "e1.png",
        "f1.png",
        "g1.png",
        "h1.png",
        "i1.png",
        "j1.png",
        "k1.png",
        "l1.png",
        "m1.png",
        "n1.png",
        "o1.png",
        "p1.png",
        "q1.png",
        "r1.png",
        "s1.png",
        "t1.png",
        "u1.png",
        "v1.png",
        "w1.png",
        "x1.png",
        "y1.png",
        "z1.png"
    ]

    var fontSet2: [String] = [
        "a2.png",
        "b2.png",
        "c2.png",
        "d2.png",
        "e2.png",
        "f2.png",
        "g2.png",
        "h2.png",
        "i2.png",
        "j2.png",
        "k2.png",
        "l2.png",
        "m2.png",
        "n2.png",
        "o2.png",
        "p2.png",
        "q2.png",
        "r2.png",
        "s2.png",
        "t2.png",
        "u2.png",
        "v2.png",
        "w2.png",
        "x2.png",
        "y2.png",
        "z2.png"
    ]

    var fontSet3: [String] = [
        "a3.png",
        "b3.png",
        "c3.png",
        "d3.png",
        "e3.png",
        "f3.png",
        "g3.png",
        "h3.png",
        "i3.png",
        "j3.png",
        "k3.png",
        "l3.png",
        "m3.png",
        "n3.png",
        "o3.png",
        "p3.png",
        "q3.png",
        "r3.png",
        "s3.png",
        "t3.png",
        "u3.png",
        "v3.png",
        "w3.png",
        "x3.png",
        "y3.png",
        "z3.png"
    ]

    var fontSet4: [String] = [
        "a4.png",
        "b4.png",
        "c4.png",
        "d4.png",
        "e4.png",
        "f4.png",
        "g4.png",
        "h4.png",
        "i4.png",
        "j4.png",
        "k4.png",
        "l4.png",
        "m4.png",
        "n4.png",
        "o4.png",
        "p4.png",
        "q4.png",
        "r4.png",
        "s4.png",
        "t4.png",
        "u4.png",
        "v4.png",
        "w4.png",
        "x4.png",
        "y4.png",
        "z4.png"
    ]

    var fontSet5: [String] = [
        "a5.png",
        "b5.png",
        "c5.png",
        "d5.png",
        "e5.png",
        "f5.png",
        "g5.png",
        "h5.png",
        "i5.png",
        "j5.png",
        "k5.png",
        "l5.png",
        "m5.png",
        "n5.png",
        "o5.png",
        "p5.png",
        "q5.png",
        "r5.png",
        "s5.png",
        "t5.png",
        "u5.png",
        "v5.png",
        "w5.png",
        "x5.png",
        "y5.png",
        "z5.png"
    ]

    var fontSet6: [String] = [
        "a6.png",
        "b6.png",
        "c6.png",
        "d6.png",
        "e6.png",
        "f6.png",
        "g6.png",
        "h6.png",
        "i6.png",
        "j6.png",
        "k6.png",
        "l6.png",
        "m6.png",
        "n6.png",
        "o6.png",
        "p6.png",
        "q6.png",
        "r6.png",
        "s6.png",
        "t6.png",
        "u6.png",
        "v6.png",
        "w6.png",
        "x6.png",
        "y6.png",
        "z6.png"
    ]

    var fontSet7: [String] = [
        "a7.png",
        "b7.png",
        "c7.png",
        "d7.png",
        "e7.png",
        "f7.png",
        "g7.png",
        "h7.png",
        "i7.png",
        "j7.png",
        "k7.png",
        "l7.png",
        "m7.png",
        "n7.png",
        "o7.png",
        "p7.png",
        "q7.png",
        "r7.png",
        "s7.png",
        "t7.png",
        "u7.png",
        "v7.png",
        "w7.png",
        "x7.png",
        "y7.png",
        "z7.png"
    ]

    var fontSet8: [String] = [
        "a8.png",
        "b8.png",
        "c8.png",
        "d8.png",
        "e8.png",
        "f8.png",
        "g8.png",
        "h8.png",
        "i8.png",
        "j8.png",
        "k8.png",
        "l8.png",
        "m8.png",
        "n8.png",
        "o8.png",
        "p8.png",
        "q8.png",
        "r8.png",
        "s8.png",
        "t8.png",
        "u8.png",
        "v8.png",
        "w8.png",
        "x8.png",
        "y8.png",
        "z8.png"
    ]

    var fontSet9: [String] = [
        "a9.png",
        "b9.png",
        "c9.png",
        "d9.png",
        "e9.png",
        "f9.png",
        "g9.png",
        "h9.png",
        "i9.png",
        "j9.png",
        "k9.png",
        "l9.png",
        "m9.png",
        "n9.png",
        "o9.png",
        "p9.png",
        "q9.png",
        "r9.png",
        "s9.png",
        "t9.png",
        "u9.png",
        "v9.png",
        "w9.png",
        "x9.png",
        "y9.png",
        "z9.png"
    ]

    var fontSet10: [String] = [
        "a10.png",
        "b10.png",
        "c10.png",
        "d10.png",
        "e10.png",
        "f10.png",
        "g10.png",
        "h10.png",
        "i10.png",
        "j10.png",
        "k10.png",
        "l10.png",
        "m10.png",
        "n10.png",
        "o10.png",
        "p10.png",
        "q10.png",
        "r10.png",
        "s10.png",
        "t10.png",
        "u10.png",
        "v10.png",
        "w10.png",
        "x10.png",
        "y10.png",
        "z10.png"
    ]

    var fontSet11: [String] = [
        "a11.png",
        "b11.png",
        "c11.png",
        "d11.png",
        "e11.png",
        "f11.png",
        "g11.png",
        "h11.png",
        "i11.png",
        "j11.png",
        "k11.png",
        "l11.png",
        "m11.png",
        "n11.png",
        "o11.png",
        "p11.png",
        "q11.png",
        "r11.png",
        "s11.png",
        "t11.png",
        "u11.png",
        "v11.png",
        "w11.png",
        "x11.png",
        "y11.png",
        "z11.png"
    ]

    var fontSet12: [String] = [
        "a12.png",
        "b12.png",
        "c12.png",
        "d12.png",
        "e12.png",
        "f12.png",
        "g12.png",
        "h12.png",
        "i12.png",
        "j12.png",
        "k12.png",
        "l12.png",
        "m12.png",
        "n12.png",
        "o12.png",
        "p12.png",
        "q12.png",
        "r12.png",
        "s12.png",
        "t12.png",
        "u12.png",
        "v12.png",
        "w12.png",
        "x12.png",
        "y12.png",
        "z12.png"
    ]
    
    var fontSet13: [String] = [
        "a13.png",
        "b13.png",
        "c13.png",
        "d13.png",
        "e13.png",
        "f13.png",
        "g13.png",
        "h13.png",
        "i13.png",
        "j13.png",
        "k13.png",
        "l13.png",
        "m13.png",
        "n13.png",
        "o13.png",
        "p13.png",
        "q13.png",
        "r13.png",
        "s13.png",
        "t13.png",
        "u13.png",
        "v13.png",
        "w13.png",
        "x13.png",
        "y13.png",
        "z13.png"
    ]

    var fontSet14: [String] = [
        "a14.png", "b14.png", "c14.png", "d14.png", "e14.png", "f14.png", "g14.png", "h14.png",
        "i14.png", "j14.png", "k14.png", "l14.png", "m14.png", "n14.png", "o14.png", "p14.png",
        "q14.png", "r14.png", "s14.png", "t14.png", "u14.png", "v14.png", "w14.png", "x14.png",
        "y14.png", "z14.png"
    ]

    var fontSet15: [String] = [
        "a15.png", "b15.png", "c15.png", "d15.png", "e15.png", "f15.png", "g15.png", "h15.png",
        "i15.png", "j15.png", "k15.png", "l15.png", "m15.png", "n15.png", "o15.png", "p15.png",
        "q15.png", "r15.png", "s15.png", "t15.png", "u15.png", "v15.png", "w15.png", "x15.png",
        "y15.png", "z15.png"
    ]

    var fontSet16: [String] = [
        "a16.png", "b16.png", "c16.png", "d16.png", "e16.png", "f16.png", "g16.png", "h16.png",
        "i16.png", "j16.png", "k16.png", "l16.png", "m16.png", "n16.png", "o16.png", "p16.png",
        "q16.png", "r16.png", "s16.png", "t16.png", "u16.png", "v16.png", "w16.png", "x16.png",
        "y16.png", "z16.png"
    ]

    var fontSet17: [String] = [
        "a17.png", "b17.png", "c17.png", "d17.png", "e17.png", "f17.png", "g17.png", "h17.png",
        "i17.png", "j17.png", "k17.png", "l17.png", "m17.png", "n17.png", "o17.png", "p17.png",
        "q17.png", "r17.png", "s17.png", "t17.png", "u17.png", "v17.png", "w17.png", "x17.png",
        "y17.png", "z17.png"
    ]

    var fontSet18: [String] = [
        "a18.png", "b18.png", "c18.png", "d18.png", "e18.png", "f18.png", "g18.png", "h18.png",
        "i18.png", "j18.png", "k18.png", "l18.png", "m18.png", "n18.png", "o18.png", "p18.png",
        "q18.png", "r18.png", "s18.png", "t18.png", "u18.png", "v18.png", "w18.png", "x18.png",
        "y18.png", "z18.png"
    ]

    var fontSet19: [String] = [
        "a19.png", "b19.png", "c19.png", "d19.png", "e19.png", "f19.png", "g19.png", "h19.png",
        "i19.png", "j19.png", "k19.png", "l19.png", "m19.png", "n19.png", "o19.png", "p19.png",
        "q19.png", "r19.png", "s19.png", "t19.png", "u19.png", "v19.png", "w19.png", "x19.png",
        "y19.png", "z19.png"
    ]

    var fontSet20: [String] = [
        "a20.png", "b20.png", "c20.png", "d20.png", "e20.png", "f20.png", "g20.png", "h20.png",
        "i20.png", "j20.png", "k20.png", "l20.png", "m20.png", "n20.png", "o20.png", "p20.png",
        "q20.png", "r20.png", "s20.png", "t20.png", "u20.png", "v20.png", "w20.png", "x20.png",
        "y20.png", "z20.png"
    ]

    var fontSet21: [String] = [
        "a21.png", "b21.png", "c21.png", "d21.png", "e21.png", "f21.png", "g21.png", "h21.png",
        "i21.png", "j21.png", "k21.png", "l21.png", "m21.png", "n21.png", "o21.png", "p21.png",
        "q21.png", "r21.png", "s21.png", "t21.png", "u21.png", "v21.png", "w21.png", "x21.png",
        "y21.png", "z21.png"
    ]

    var fontSet22: [String] = [
        "a22.png", "b22.png", "c22.png", "d22.png", "e22.png", "f22.png", "g22.png", "h22.png",
        "i22.png", "j22.png", "k22.png", "l22.png", "m22.png", "n22.png", "o22.png", "p22.png",
        "q22.png", "r22.png", "s22.png", "t22.png", "u22.png", "v22.png", "w22.png", "x22.png",
        "y22.png", "z22.png"
    ]

    var fontSet23: [String] = [
        "a23.png", "b23.png", "c23.png", "d23.png", "e23.png", "f23.png", "g23.png", "h23.png",
        "i23.png", "j23.png", "k23.png", "l23.png", "m23.png", "n23.png", "o23.png", "p23.png",
        "q23.png", "r23.png", "s23.png", "t23.png", "u23.png", "v23.png", "w23.png", "x23.png",
        "y23.png", "z23.png"
    ]

    var fontSet24: [String] = [
        "a24.png", "b24.png", "c24.png", "d24.png", "e24.png", "f24.png", "g24.png", "h24.png",
        "i24.png", "j24.png", "k24.png", "l24.png", "m24.png", "n24.png", "o24.png", "p24.png",
        "q24.png", "r24.png", "s24.png", "t24.png", "u24.png", "v24.png", "w24.png", "x24.png",
        "y24.png", "z24.png"
    ]

    var fontSet25: [String] = [
        "a25.png", "b25.png", "c25.png", "d25.png", "e25.png", "f25.png", "g25.png", "h25.png",
        "i25.png", "j25.png", "k25.png", "l25.png", "m25.png", "n25.png", "o25.png", "p25.png",
        "q25.png", "r25.png", "s25.png", "t25.png", "u25.png", "v25.png", "w25.png", "x25.png",
        "y25.png", "z25.png"
    ]

    var fontSet26: [String] = [
        "a26.png", "b26.png", "c26.png", "d26.png", "e26.png", "f26.png", "g26.png", "h26.png",
        "i26.png", "j26.png", "k26.png", "l26.png", "m26.png", "n26.png", "o26.png", "p26.png",
        "q26.png", "r26.png", "s26.png", "t26.png", "u26.png", "v26.png", "w26.png", "x26.png",
        "y26.png", "z26.png"
    ]

    var fontSet27: [String] = [
        "a27.png", "b27.png", "c27.png", "d27.png", "e27.png", "f27.png", "g27.png", "h27.png",
        "i27.png", "j27.png", "k27.png", "l27.png", "m27.png", "n27.png", "o27.png", "p27.png",
        "q27.png", "r27.png", "s27.png", "t27.png", "u27.png", "v27.png", "w27.png", "x27.png",
        "y27.png", "z27.png"
    ]

    var fontSet28: [String] = [
        "a28.png", "b28.png", "c28.png", "d28.png", "e28.png", "f28.png", "g28.png", "h28.png",
        "i28.png", "j28.png", "k28.png", "l28.png", "m28.png", "n28.png", "o28.png", "p28.png",
        "q28.png", "r28.png", "s28.png", "t28.png", "u28.png", "v28.png", "w28.png", "x28.png",
        "y28.png", "z28.png"
    ]
}

