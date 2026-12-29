"""Kâşif karakterinin çizimi. Çalıştırınca lib/kasif_cizim.dart yeniden üretilir.

python arac/kasif_ciz.py            -> dart dosyası
python arac/kasif_ciz.py onizle.html -> ayrıca tarayıcı önizlemesi
Yollar yalnızca M L C Q Z ve mutlak koordinat kullanır.
"""
import math, re, sys

# --- şekil yardımcıları: (yol, renk, renk2, kalınlık, saydamlık)
def P(d, r, r2=None, o=1): return (d, r, r2, 0, o)
def S(d, r, k, o=1): return (d, r, None, k, o)
def n(v): return ('%.1f' % v).rstrip('0').rstrip('.')
def E(x, y, a, b, r, r2=None, o=1):
    k = .5523
    q = [(x+a,y),(x+a,y+b*k),(x+a*k,y+b),(x,y+b),(x-a*k,y+b),(x-a,y+b*k),(x-a,y),
         (x-a,y-b*k),(x-a*k,y-b),(x,y-b),(x+a*k,y-b),(x+a,y-b*k),(x+a,y)]
    s = [f'{n(p)} {n(z)}' for p, z in q]
    return (f'M{s[0]} C{s[1]} {s[2]} {s[3]} C{s[4]} {s[5]} {s[6]} C{s[7]} {s[8]} {s[9]} C{s[10]} {s[11]} {s[12]} Z', r, r2, 0, o)
def R(x, y, w, h, k, r, r2=None, o=1):
    X, Y = x+w, y+h
    return (f'M{n(x+k)} {n(y)} L{n(X-k)} {n(y)} Q{n(X)} {n(y)} {n(X)} {n(y+k)} L{n(X)} {n(Y-k)} Q{n(X)} {n(Y)} {n(X-k)} {n(Y)} '
            f'L{n(x+k)} {n(Y)} Q{n(x)} {n(Y)} {n(x)} {n(Y-k)} L{n(x)} {n(y+k)} Q{n(x)} {n(y)} {n(x+k)} {n(y)} Z', r, r2, 0, o)
def yildiz(x, y, r, c, o=1):
    i = r*.22
    return (f'M{n(x)} {n(y-r)} Q{n(x+i*.6)} {n(y-i*.6)} {n(x+r)} {n(y)} Q{n(x+i*.6)} {n(y+i*.6)} {n(x)} {n(y+r)} Q{n(x-i*.6)} {n(y+i*.6)} {n(x-r)} {n(y)} Q{n(x-i*.6)} {n(y-i*.6)} {n(x)} {n(y-r)} Z', c, None, 0, o)

# --- katman: hareket türü, şekiller, dönme noktası, güç, tur (dakikada), faz
def K(h, sek, x=0, y=0, g=0, tur=0, faz=0): return (h, sek, x, y, g, tur, faz)
sabit = 'sabit'

ANA, KOYU, ACIK = 'ANA', 'KOYU', 'ACIK'   # kıyafet renkleri
KURSUN = '#14213D'
TEN, TEN2, TENG = '#FFDDBB', '#F6C49A', '#E3A67C'
SAC, SAC2, SACP = '#6B4026', '#432518', '#93603A'
DERI, DERI2 = '#9A6238', '#6E4224'
ALT, ALT2, ALTK = '#FFD978', '#E39A2D', '#B87216'

# ================= ARKA PLANLAR (320 x 280) =================
def bulut(x, y, s, o=.95):
    e = lambda a, b, r: E(x+a*s, y+b*s, r*s, r*s*.82, '#FFFFFF', '#E9F4FB', o)
    return [e(-17, 3, 11), e(17, 4, 10), e(0, -3, 15), R(x-27*s, y+1*s, 53*s, 11*s, 5*s, '#EFF7FC', None, o)]
def cim(renk):
    return [S(f'M{x} {y} Q{x-1} {y-5} {x-4} {y-7} M{x} {y} Q{x} {y-6} {x+1} {y-9} M{x} {y} Q{x+2} {y-4} {x+5} {y-6}', renk, 1.6)
            for x, y in [(28,262),(76,270),(232,266),(286,258),(262,272),(48,248)]]
def cicek(x, y, r):
    return [S(f'M{x} {y} L{x} {y+9}', '#3F8F4F', 1.6)] + [E(x+3*math.cos(a), y+3*math.sin(a), 2.3, 2.3, r) for a in [i*math.pi*.4 for i in range(5)]] + [E(x, y, 1.9, 1.9, ALT)]
isin = [P(f'M{n(268+27*math.cos(a-.11))} {n(46+27*math.sin(a-.11))} L{n(268+39*math.cos(a))} {n(46+39*math.sin(a))} L{n(268+27*math.cos(a+.11))} {n(46+27*math.sin(a+.11))} Z', '#FFE08A', None, .85) for a in [i*math.pi/6 for i in range(12)]]

gokyuzu = [
 K(sabit, [R(0,0,320,280,0,'#7CC8F2','#E3F5FC')]),
 K('don', isin, 268, 46, 0, 2),
 K(sabit, [E(268,46,31,31,'#FFF3C4',None,.45), E(268,46,22,22,'#FFE48C','#FFB93B')]),
 K('kay', bulut(60,48,1.1), g=420, tur=1, faz=.12),
 K('kay', bulut(60,92,.75,.85), g=420, tur=2, faz=.62),
 K('kay', bulut(60,26,.6,.8), g=420, tur=1, faz=.72),
 K('yuz', [S('M44 66 Q49 60 54 66 Q59 60 64 66','#4A6A86',2), S('M68 54 Q72 49 76 54 Q80 49 84 54','#4A6A86',1.7)], g=5, tur=9),
 K(sabit, [
   P('M0 192 C30 160 64 158 98 182 C134 150 176 150 214 180 C250 156 290 158 320 184 L320 280 L0 280 Z','#A9DDB4','#7CC493'),
   P('M0 216 C50 188 112 192 160 212 C212 190 270 192 320 214 L320 280 L0 280 Z','#79C784','#4EA866'),
   R(36,184,5,18,1,'#7A5232'), E(38,176,13,15,'#5DB56E','#2F8A50'), E(33,171,5,5,'#8AD496',None,.6),
   R(278,182,5,20,1,'#7A5232'), E(281,172,15,17,'#5DB56E','#2F8A50'), E(275,166,6,6,'#8AD496',None,.6),
   P('M0 236 C70 222 240 222 320 236 L320 280 L0 280 Z','#63B768','#3C9450')]
   + cim('#2F7F43')),
 K('sal', cicek(40,250,'#FF8FA3')+cicek(62,258,'#FFFFFF'), 52, 268, 4, 15),
 K('sal', cicek(252,252,'#FFFFFF')+cicek(276,246,'#FF8FA3'), 264, 264, 4, 15, .4),
]
palmiye = lambda x, y: [S(f'M{x} {y} Q{x+5} {y-26} {x-1} {y-50}','#8A5A30',5), S(f'M{x+1} {y-4} Q{x+5} {y-26} {x} {y-48}','#B07A45',1.6)]
yaprak = lambda x, y: [P(f'M{x} {y} Q{x+a*.5} {y+b-10} {x+a} {y+b} Q{x+a*.45} {y+b*.5+1} {x} {y} Z', '#3F9A5E','#24744A') for a, b in [(-26,9),(-20,-9),(-13,20),(26,9),(20,-9),(13,20)]] + [E(x-2,y+3,2.6,2.6,DERI2), E(x+3,y+4,2.6,2.6,DERI2)]
col = [
 K(sabit, [R(0,0,320,280,0,'#FF9F6B','#FFE9BE'), E(236,92,52,52,'#FFF1C0',None,.35), E(236,92,36,36,'#FFF1C0',None,.5), E(236,92,24,24,'#FFF6D6','#FFD36B')]),
 K('kay', bulut(60,40,.8,.55), g=420, tur=1, faz=.2),
 K('kay', bulut(60,66,.55,.5), g=420, tur=1, faz=.7),
 K(sabit, [
   P('M8 204 L64 122 L122 204 Z','#EDBB72','#D69A4C'), P('M64 122 L122 204 L78 204 Z','#B97B37',None,.75),
   S('M52 139.6 L69.5 139.6 M40.500 156.500 L72.500 156.500 M29 173.400 L75 173.400 M17.500 190 L77 190'.replace('00 ',' '),'#C98C42',1,.6),
   P('M232 204 L270 148 L310 204 Z','#EDBB72','#D69A4C'), P('M270 148 L310 204 L280 204 Z','#B97B37',None,.75),
   P('M0 206 C60 184 120 196 170 204 C226 184 280 192 320 202 L320 280 L0 280 Z','#F3C77F','#E3AC5C')]),
 K('yuz', [P('M252 204 C250 194 255 191 259 190 C263 182 270 182 273 190 C278 192 281 192 284 186 L285 180 C286 176 293 176 295 180 L290 183 C291 193 287 199 282 200 L281 213 L278.5 213 L277 202 L259 202 L257.5 213 L255 213 Z','#8D5B33')], g=.8, tur=14),
 K(sabit, [P('M0 232 C80 214 230 216 320 234 L320 280 L0 280 Z','#EDBE74','#D29A4A'),
   S('M12 250 Q36 244 60 250 M22 264 Q48 258 74 264 M246 252 Q270 246 296 252 M232 268 Q258 262 284 268','#C0863B',1.6,.55)] + palmiye(38,238)),
 K('sal', yaprak(37,188), 37, 188, 3, 11),
 K(sabit, [R(276,228,9,26,4.500,'#5BAA6B','#337F4C'), S('M280 244 L270 244 L270 235 M281 240 L291 240 L291 232','#469A5B',5), E(280.500,227,3,2.500,'#FF8FA3')]),
]
gece = [
 K(sabit, [R(0,0,320,280,0,'#121A3E','#4B4A8C'), P('M0 40 C80 90 220 30 320 96 L320 130 C220 70 90 130 0 84 Z','#8C86D8',None,.16)]),
] + [K('parla', [yildiz(x,y,r,'#FFFFFF') for x,y,r in g], g=.75, tur=t, faz=f) for g, t, f in [
   ([(24,30,4),(120,18,3),(206,52,3.500),(300,92,3)], 17, 0),
   ([(56,72,3),(88,40,4.500),(182,22,3),(228,20,4)], 23, .3),
   ([(20,112,3),(44,14,2.500),(150,48,2.500),(306,24,3.500),(240,86,3)], 19, .6)]] + [
 K(sabit, [E(x,y,.9,.9,'#FFFFFF',None,.7) for x,y in [(12,64),(70,20),(104,66),(136,34),(168,66),(196,34),(216,72),(286,66),(36,92),(292,128),(76,104),(248,118)]]
   + [E(266,48,31,31,'#FFF4CF',None,.14), E(266,48,22,22,'#FFF9E2','#F6DD9C'), E(259,43,4.500,4.500,'#E6C883',None,.55), E(272,55,3.500,3.500,'#E6C883',None,.55), E(271,40,2.300,2.300,'#E6C883',None,.55)]),
 K('kayan', [S('M60 30 L92 18','#FFFFFF',1.200,.5), S('M60 30 L72 25.500','#FFFFFF',2.200), E(60,30,2.200,2.200,'#FFFFFF')], g=0, tur=6),
 K(sabit, [
   P('M0 196 L40 150 L66 176 L104 134 L150 188 L196 148 L236 186 L276 142 L320 190 L320 280 L0 280 Z','#38407A','#2B3266'),
   P('M104 134 L116 148 L108 152 L102 146 L93 146 Z M276 142 L287 155 L278 158 L272 151 L265 154 Z M40 150 L49 159 L41 162 L32 159 Z','#8E95CF',None,.8),
   P('M0 214 C60 194 120 200 164 212 C220 196 280 198 320 210 L320 280 L0 280 Z','#26385C','#1D2D4D'),
   P('M0 236 C70 222 240 222 320 236 L320 280 L0 280 Z','#2C4B58','#1B3341'),
   P('M8 246 L42 190 L78 246 Z','#F0A24A','#C8553D'), P('M42 190 L78 246 L60 246 Z','#9C3E2B',None,.7), P('M42 204 L55 246 L30 246 Z','#FFE7A6','#FFB94F'), S('M42 190 L38 183 M42 190 L46 183',DERI2,2.500),
   S('M256 256 L284 248 M256 248 L284 256',DERI2,5), E(270,257,20,4,'#101C2A',None,.35)]),
 K('parla', [E(270,240,34,26,'#FFB347',None,.28)], g=.5, tur=70),
 K('alev', [P('M270 216 C276 226 284 232 282 242 C280 250 260 250 258 242 C256 235 264 230 265 224 C267 227 269 224 270 216 Z','#FFB23E','#E8542B'), P('M271 230 C275 236 278 239 276 244 C274 248 266 248 264.500 244 C264 240 269 237 271 230 Z','#FFF0A8','#FFC94F')], 270, 250, .1, 90),
]
dalga = lambda y, a, b, o=1: P(f'M-40 {y} ' + ' '.join(f'Q{x+10} {y-6} {x+20} {y} Q{x+30} {y+6} {x+40} {y}' for x in range(-40,360,40)) + ' L360 280 L-40 280 Z', a, b, o)
deniz = [
 K(sabit, [R(0,0,320,280,0,'#6EC3EE','#DDF4FA'), E(58,50,29,29,'#FFF3C4',None,.4), E(58,50,20,20,'#FFE48C','#FFB93B')]),
 K('kay', bulut(60,40,.9), g=420, tur=1, faz=.5), K('kay', bulut(60,80,.6,.85), g=420, tur=2, faz=.1),
 K('yuz', [S('M206 40 Q213 32 220 40 Q227 32 234 40','#FFFFFF',2.600), S('M170 28 Q175 22 180 28 Q185 22 190 28','#FFFFFF',2.200)], g=6, tur=10),
 K(sabit, [P('M0 152 C24 134 46 136 62 148 C74 142 88 144 98 152 Z','#86BF9A','#5E9F86')]),
 K(sabit, [R(0,150,320,130,0,'#3FA3CC','#1E6E9C')]),
 K('sag', [dalga(160,'#5DB9DC','#2F8DBB',.7)], g=12, tur=10),
 K('gemi', [
   S('M254 158 L254 92 M278 158 L278 104',DERI2,3),
   P('M252 98 C232 108 228 132 230 146 L252 146 Z','#FFFDF5','#E7DCC4'), P('M256 96 C274 106 276 128 275 144 L256 144 Z','#FFFDF5','#EADFC8'), P('M280 108 C294 116 297 132 296 145 L280 145 Z','#FFFDF5','#E7DCC4'),
   S('M231 134 L252 134 M256 133 L275.500 133','#C8553D',3.500,.85),
   P('M254 92 L254 82 L268 87 Z','#D8432F'),
   P('M218 152 L304 150 C303 166 296 176 286 177 L238 177 C228 176 220 166 218 152 Z','#A66A3B','#6E4224'), S('M221 158 L303 156',ALT,2.500), 
   E(242,166,2.400,2.400,'#40271A'), E(256,166,2.400,2.400,'#40271A'), E(270,166,2.400,2.400,'#40271A'), E(284,165,2.400,2.400,'#40271A')], 262, 176, 2.500, 11),
 K('sag', [dalga(178,'#46A9D1','#22789F',.92)], g=-14, tur=13),
 K('yuz', [P('M34 204 C40 186 58 184 66 196 C62 195 58 197 57 204 Z','#5F7F9E','#3E5C7B'), P('M46 189 L42 180 L53 186 Z','#3E5C7B')], g=7, tur=14),
 K('sag', [dalga(202,'#2F94BF','#155B84',.96)], g=16, tur=11),
 K(sabit, [R(40,238,9,42,2,DERI2), R(272,238,9,42,2,DERI2), R(16,232,288,13,3,'#C98F58','#A56C3B'), R(6,245,308,15,3,'#BD814B','#925B30'), R(0,260,320,20,3,'#A9703F','#7B4A27'),
   S('M96 233 L92 244 M216 233 L221 244 M66 246 L60 259 M160 246 L160 259 M252 246 L258 259 M118 261 L114 279 M210 261 L214 279','#6B4022',1.600,.7),
   R(30,214,13,34,3,'#A9703F','#6E4224'), R(278,214,13,34,3,'#A9703F','#6E4224'), S('M29 224 Q36 228 44 224 M29 229 Q36 233 44 229','#EAD9B0',3), S('M277 224 Q284 228 292 224 M277 229 Q284 233 292 229','#EAD9B0',3)]),
]
def kule(x, y, w, h):
    s = [R(x,y,w,h,0,'#E3D3B8','#B59E7F'), P(f'M{x+w*.62} {y} L{x+w} {y} L{x+w} {y+h} L{x+w*.62} {y+h} Z','#8F7859',None,.3)]
    a = w/5
    s += [R(x-3+i*(w+6-a*1.200)/2, y-9, a*1.200, 10, 1, '#E3D3B8','#CDB996') for i in range(3)] + [R(x-3,y-1,w+6,5,1,'#CDB996')]
    s += [P(f'M{x+w/2-4} {y+30} L{x+w/2-4} {y+20} Q{x+w/2} {y+13} {x+w/2+4} {y+20} L{x+w/2+4} {y+30} Z','#4B3B2C')]
    s += [S(f'M{x+4} {y+h*.5} L{x+11} {y+h*.5} M{x+w-14} {y+h*.62} L{x+w-6} {y+h*.62} M{x+6} {y+h*.78} L{x+14} {y+h*.78}','#9C8566',1.600,.7)]
    return s
bayrak = lambda x, y: P(f'M{x} {y} Q{x+8} {y-4} {x+14} {y} Q{x+20} {y+4} {x+27} {y} L{x+27} {y+14} Q{x+20} {y+18} {x+14} {y+14} Q{x+8} {y+10} {x} {y+14} Z','#E2553F','#B3261E')
kale = [
 K(sabit, [R(0,0,320,280,0,'#8E9BE0','#FFD9BD'), E(160,120,70,60,'#FFF3DC',None,.45)]),
 K('kay', bulut(60,34,.95,.8), g=420, tur=1, faz=.3), K('kay', bulut(60,70,.6,.7), g=420, tur=2, faz=.8),
 K(sabit, [P('M0 190 C50 158 96 166 140 184 C200 156 262 160 320 186 L320 280 L0 280 Z','#9DB890','#7FA07A')]),
 K(sabit, [S('M46 90 L46 58 M274 90 L274 58',DERI2,2.500), E(46,57,2.500,2.500,ALT), E(274,57,2.500,2.500,ALT)]),
 K('dalgalan', [bayrak(47,60)], 47, 67, .12, 24), K('dalgalan', [bayrak(275,60)], 275, 67, .12, 24, .3),
 K(sabit, [R(60,140,200,96,0,'#D9C7A8','#B39B7A')] + [R(62+i*22,131,13,11,1,'#D9C7A8') for i in range(9)]
   + [S('M74 156 L88 156 M100 170 L114 170 M80 188 L94 188 M212 158 L226 158 M232 176 L246 176 M206 196 L220 196','#9C8566',1.800,.6)]
   + kule(26,98,42,140) + kule(252,98,42,140)
   + [P('M128 236 L128 186 C128 164 192 164 192 186 L192 236 Z','#6B4A30','#4B301E'), S('M128 236 L128 186 C128 164 192 164 192 186 L192 236','#A48C6B',5),
      P('M0 236 C70 222 240 222 320 236 L320 280 L0 280 Z','#8DBB72','#5E9455'), P('M136 230 L184 230 L214 280 L106 280 Z','#EAD3A2','#D3B47C')] + cim('#4C8146')),
]
ARKA = [gokyuzu, col, gece, deniz, kale]

# ================= KARAKTER (200 x 260) =================
canta = [
 R(58,132,84,54,14,DERI,DERI2), R(64,152,72,30,8,'#B67B48','#84522D'), 
 R(54,120,92,18,9,'#D9B27A','#A87B45'), E(56,129,6,9,'#F0D3A0','#C89C62'), S('M56 125 Q60 129 56 133','#A87B45',1.500), E(144,129,6,9,'#F0D3A0','#C89C62'), S('M144 125 Q140 129 144 133','#A87B45',1.500),
 R(68,119,5,20,1.500,DERI2), R(127,119,5,20,1.500,DERI2)]
bacak = [
 P('M76 184 L99 184 L98 224 L79 224 Z','#C9A877','#9A7B50'), P('M101 184 L124 184 L121 224 L102 224 Z','#C9A877','#9A7B50'),
 P('M92 184 L99 184 L98 224 L93 224 Z M117 184 L124 184 L121 224 L116 224 Z','#7D6038',None,.28),
 # çizmeler
 P('M77 212 L99 212 L99 240 L70 240 C69 231 75 229 77 226 Z','#8A5430','#57321B'), P('M101 212 L123 212 L123 226 C125 229 131 231 130 240 L101 240 Z','#8A5430','#57321B'),
 R(75,209,26,7,3,'#B67B48','#8E5A32'), R(99.500,209,26,7,3,'#B67B48','#8E5A32'),
 R(68,238,32,6,2.500,'#33200F'), R(100.500,238,32,6,2.500,'#33200F'),
 S('M82 221 L90 223 M82 227 L90 229 M118 221 L110 223 M118 227 L110 229','#E9CFA0',1.600), E(77,234,3.500,2,'#C08A5A',None,.6), E(124,234,3.500,2,'#C08A5A',None,.6)]
govde_yol = 'M75 134 C80 125 90 121 100 121 C110 121 120 125 125 134 L129 188 C120 194 80 194 71 188 Z'
kemer = [R(71,176,58,9,3,'#7A4A28','#563117'), R(94,174.500,12,12,3,ALT,ALT2), R(97,177.500,6,6,1.500,'#6B3F20')]
def ceket(dugme='#FFE7B0'):
    return [P(govde_yol,ANA,KOYU), P('M75 134 C78 128 82 125 86 123 L82 190 C78 190 74 189 71 188 Z',ACIK,None,.35), P('M125 134 C122 128 119 125 116 123 L119 191 C123 190 127 189 129 188 Z',KOYU,None,.55),
      P('M88 121 L112 121 L100 150 Z','#FFF9EC','#EADFC8'),
      P('M86 122 L91 119 L101 146 L94 150 C88 142 85 132 86 122 Z',ACIK,ANA), P('M114 122 L109 119 L99 146 L106 150 C112 142 115 132 114 122 Z',ACIK,ANA),
      S('M100 148 L100 176',KOYU,1.600), E(103.500,157,1.700,1.700,dugme), E(103.500,168,1.700,1.700,dugme),
      R(77,152,15,14,2.500,ANA,KOYU), P('M77 154.500 Q77 152 79.500 152 L89.500 152 Q92 152 92 154.500 L92 157 L84.500 160.500 L77 157 Z',ACIK), E(84.500,157,1.300,1.300,dugme),
      R(109,152,15,14,2.500,ANA,KOYU), P('M109 154.500 Q109 152 111.500 152 L121.500 152 Q124 152 124 154.500 L124 157 L116.500 160.500 L109 157 Z',ACIK), E(116.500,157,1.300,1.300,dugme)]
aski = [S('M81 126 C80 142 79 158 80 174',DERI2,6), S('M119 126 C120 142 121 158 120 174',DERI2,6), S('M80.500 128 C79.500 142 78.500 158 79.500 173','#B67B48',2), S('M118.500 128 C119.500 142 120.500 158 119.500 173','#B67B48',2),
        R(76.500,144,8,6,1.500,ALT,ALT2), R(115.500,144,8,6,1.500,ALT,ALT2)]
fular = lambda a, b: [P('M84 122 C90 129 110 129 116 122 C118 128 114 134 100 135 C86 134 82 128 84 122 Z',a,b), P('M97 132 L104 132 L109 147 L101 145 L95 149 Z',a,b), E(100.500,132.500,4,3.500,b)]
sade = ceket()+kemer+aski
govdeler = [
 sade+fular('#F2734F','#C8432B'),
 sade+fular('#2BA49A','#0F766E'),
 ceket('#FFD978')+kemer+[S('M75 136 Q100 128 125 136',ALT2,0.1), E(100,128,6,6,ALT,ALT2), E(100,128,3.500,3.500,'#9FE3FF','#3A86C8')],
 ceket('#FFFFFF')+kemer+aski+[S('M80 187 Q100 192 120 187','#FFF3C9',2)]+fular('#7A55A5','#54377A'),
 ceket(ALT)+[S('M88 121 L100 149 L112 121','#FFFFFF',2.200), S('M73 186 Q100 193 127 186',ALT,2.200)]+kemer+[P('M73 133 C76 126 83 124 89 124 L87 131 C82 131 77 133 74 137 Z',ALT,ALT2), P('M127 133 C124 126 117 124 111 124 L113 131 C118 131 123 133 126 137 Z',ALT,ALT2)]
   +[S('M75 137 L75 141 M79 134 L79 139 M83 132 L83 137 M125 137 L125 141 M121 134 L121 139 M117 132 L117 137',ALT2,1.600)],
 [P('M75 134 C80 125 90 121 100 121 C110 121 120 125 125 134 L135 216 C118 223 82 223 65 216 Z',ANA,KOYU), P('M75 134 C78 128 82 125 86 123 L78 219 C73 218 69 217 65 216 Z',ACIK,None,.35), P('M125 134 C122 128 119 125 116 123 L124 219 C128 218 132 217 135 216 Z',KOYU,None,.6),
   P('M92 121 L108 121 L110 221 L90 221 Z','#FFF1D2','#EBD3A0'), S('M91 122 L89.500 221 M109 122 L110.500 221',ALT2,3.500), S('M91 122 L89.500 221 M109 122 L110.500 221',ALT,1.200),
   S('M66 214 C82 221 118 221 134 214',ALT2,3.500), S('M66 213 C82 220 118 220 134 213',ALT,1.200),
   R(72,168,56,14,4,'#2BA49A','#0F766E'), S('M73 172 L127 172 M73 178 L127 178',ALT,1.200), E(100,175,6,6,ALT,ALT2), E(100,175,3,3,'#E2553F','#9C1C14')]
   +[x for a,b in [(81,146),(119,146),(78,198),(122,198)] for x in (E(a,b,3.400,4.600,ALT,ALT2), E(a,b,1.500,2.300,'#E2553F'))]
   +[P('M82 123 C88 117 112 117 118 123 L113 131 C108 127 92 127 87 131 Z','#FFF6E2','#D9C39B')],
]
pelerin = [P('M80 124 C60 140 50 190 46 226 C60 234 72 226 84 232 C96 238 108 230 118 233 C130 236 144 232 154 226 C150 190 140 140 120 124 Z','#8F6BC0','#54377A'), S('M70 150 C62 176 60 200 60 226 M130 150 C138 176 140 200 141 228','#432A63',2,.5)]
pelerin_on = [P('M78 124 C88 118 112 118 122 124 L127 140 C116 131 84 131 73 140 Z','#A583D3','#6D4C91')]

ARKA_GOVDE = [canta, canta, pelerin, canta, [], []]

sol_kol = [S('M79 141 Q66 154 62 171',ANA,16), S('M76 139 Q64 151 59 167',ACIK,3,.55), S('M64.500 165 L58 163.500',KOYU,0.1),
  E(60.500,181,7.500,8,TEN,TEN2), S('M55 181 Q53.500 186 56 189 M60 183 L59.500 190 M64.500 182 L64.500 188',TENG,1.300,.8), S('M67 178 Q70 180 69 184',TEN2,4.500), S('M54.500 172.500 L67.500 176',KOYU,6), S('M55 171 L68 174.500',ACIK,1.500,.8)]
sag_kol = [S('M121 141 Q134 168 148 155',ANA,16), S('M126 143 Q136 162 146 151',ACIK,3,.5), S('M146.500 148.500 L154.500 159.500',KOYU,6), S('M144.500 150 L152.500 161',ACIK,1.500,.8)]
el = [E(158,149,8,7.500,TEN,TEN2), S('M153 144 L162 143 M153 148.500 L164 147.500 M154 153 L163 152.500',TENG,1.300,.8)]
bos_el = [E(158,149,7.500,7.500,TEN,TEN2), S('M156 144 L159 135',TEN2,4.500), S('M160 145 L165 137',TEN2,4.500), S('M163 148 L169.500 142',TEN2,4.500), S('M152 147 L149 140',TEN2,4.500)]

# --- baş
kulak = [E(61,88,7,9,TEN,TEN2), E(139,88,7,9,TEN,TEN2), S('M58.500 84 Q62 86 60 92',TENG,1.800), S('M141.500 84 Q138 86 140 92',TENG,1.800)]
sac_arka = [P('M57 92 C46 50 66 24 100 24 C134 24 154 50 143 92 C142 100 138 104 134 106 L66 106 C62 104 58 100 57 92 Z',SAC,SAC2)]
yuz = [P('M62 80 C62 52 78 40 100 40 C122 40 138 52 138 80 C138 106 121 122 100 122 C79 122 62 106 62 80 Z',TEN,TEN2),
  P('M66 98 C74 116 88 121 100 121.500 C112 121 126 116 134 98 C128 112 112 117 100 117 C88 117 72 112 66 98 Z',TENG,None,.35),
  E(74,101,7.500,5,'#FF8F7A',None,.38), E(126,101,7.500,5,'#FF8F7A',None,.38),
  S('M71 100 L72 101.500 M75.500 99.500 L76.500 101 M73.500 103.500 L74.500 105 M129 100 L128 101.500 M124.500 99.500 L123.500 101 M126.500 103.500 L125.500 105','#C97B55',1.300,.6),
  S('M98 97 Q100.500 100 103 97.500',TENG,2.200)]
kas = [S('M76 73.500 Q83 68.500 91 72.500',SAC2,3.400), S('M109 72.500 Q117 68.500 124 73.500',SAC2,3.400)]
agiz = [P('M87 105 Q100 109.500 113 105 Q111.500 117.500 100 117.500 Q88.500 117.500 87 105 Z','#8E2A24','#6A1B18'), P('M89 105.700 Q100 109.500 111 105.700 L110 109.500 Q100 112 90 109.500 Z','#FFFFFF'), P('M92.500 115 Q100 109.500 107.500 115 Q104 117.500 100 117.500 Q96 117.500 92.500 115 Z','#F2827B'), S('M85.500 104 Q87 105.500 88 105.300 M114.500 104 Q113 105.500 112 105.300',TENG,1.700)]
goz = [E(83.500,86,8.300,9.300,'#FFFFFF','#F1F1F6'), E(116.500,86,8.300,9.300,'#FFFFFF','#F1F1F6')]
bebek = [x for a in (84.500,115.500) for x in (E(a,87,6.300,7.500,'#5A3216','#A8662E'), E(a,87,3.500,4.500,'#1C100A'), E(a-2.200,83.600,2.300,2.600,'#FFFFFF'), E(a+2.400,90,1.200,1.300,'#FFFFFF',None,.85))]
kirpik = [S('M74.500 83 Q77 76.500 84 76.300 Q90.500 76.500 92 82.500',SAC2,2.700), S('M125.500 83 Q123 76.500 116 76.300 Q109.500 76.500 108 82.500',SAC2,2.700), S('M75 82 L71.500 79.500 M125 82 L128.500 79.500',SAC2,2.200)]
kapali = [E(83.500,86,9,10,TEN), E(116.500,86,9,10,TEN), S('M75.500 87 Q83.500 93 91.500 87 M108.500 87 Q116.500 93 124.500 87',SAC2,2.900)]
perce = [P('M59 88 C52 54 70 30 102 30 C132 30 149 54 141 88 C139 80 136 72 131 64 C126 68 120 68 113 62 C107 69 95 72 84 66 C78 71 66 76 59 88 Z',SAC,SAC2),
  S('M72 58 C78 46 88 40 100 39 M108 40 C120 42 129 50 133 60 M90 58 C94 52 99 48 105 47',SACP,2.600,.75), P('M96 32 C98 22 108 18 114 20 C110 23 109 27 110 32 Z',SAC,SAC2)]

# --- kız kâşif: uzun saç, kâkül, ince kaş, uzun kirpik, küpe ve kurdele
kiz_sac_arka = [P('M56 90 C45 50 66 24 100 24 C134 24 155 50 144 90 C147 108 158 120 155 140 C153 154 143 161 131 158 C136 153 135 148 131 146 L69 146 C65 148 64 153 69 158 C57 161 47 154 45 140 C42 120 53 108 56 90 Z',SAC,SAC2),
  S('M57 104 C52 116 50 128 53 142 M63 110 C59 122 58 134 61 147 M143 104 C148 116 150 128 147 142 M137 110 C141 122 142 134 139 147',SACP,2.200,.6)]
kiz_perce = [P('M58 92 C51 54 70 30 102 30 C132 30 150 54 142 92 C142 104 141 112 136 118 C138 102 138 88 131 73 C124 69 116 62 110 50 C101 62 86 69 71 71 C64 86 62 102 64 118 C59 112 58 104 58 92 Z',SAC,SAC2),
  S('M66 66 C70 52 84 41 101 40 M112 41 C124 44 133 54 136 68 M84 60 C93 56 100 50 105 44',SACP,2.600,.75), S('M61 88 C60 98 60.500 106 62.500 112 M139.500 88 C140.500 98 140 106 138 112',SACP,1.800,.6)]
kiz_kas = [S('M76.500 73.500 Q83.500 69.500 90.500 73',SAC2,2.300), S('M109.500 73 Q116.500 69.500 123.500 73.500',SAC2,2.300)]
kiz_kirpik = [S('M74.500 83.500 Q77 76.300 84 76 Q90.500 76.300 92 82.500',SAC2,3), S('M125.500 83.500 Q123 76.300 116 76 Q109.500 76.300 108 82.500',SAC2,3),
  S('M75 83 L69.800 80.500 M76.500 79.800 L72.200 76 M125 83 L130.200 80.500 M123.500 79.800 L127.800 76',SAC2,2.200)]
kupe = [E(63.500,101,2.600,2.600,ALT,ALT2), E(136.500,101,2.600,2.600,ALT,ALT2)]
kurdele = [P('M131 43 C120 28 112 32 114 44 C115 53 124 52 131 45 Z','#FF8F7A','#D9482F'), P('M132 43 C140 26 151 28 151 40 C151 51 140 51 132 46 Z','#FF8F7A','#D9482F'), P('M130 46 L122 60 L129 58 L132 48 Z M133 46 L144 58 L137 59 L131 48 Z','#E8604A','#B8341F'), S('M118 38 Q124 40 129 44 M147 36 Q141 39 135 43','#B8341F',1.500,.6), E(131.500,44.500,4.600,4.600,'#FFA896','#D9482F')]

sapkalar = [
 [],
 [ # kasket
  K(sabit, [P('M53 62 C46 32 74 14 104 16 C136 18 154 38 147 62 C120 54 78 54 53 62 Z','#D9694F','#A33E2A'), S('M100 17 C84 28 78 42 77 56 M101 17 C116 28 122 42 124 56','#8C3322',1.600,.55), P('M62 50 C64 34 78 24 92 22 C78 30 70 40 70 52 Z','#F0937C',None,.6),
    P('M54 60 C84 50 118 50 147 60 C152 66 148 70 140 68 C112 58 84 60 58 70 C50 71 49 64 54 60 Z','#8C3322','#6D2416'), E(101,16.500,5,3.500,'#E98A72','#A33E2A'), E(100,42,7,7,ALT,ALT2), yildiz(100,42,5,'#8C3322')])],
 [ # kâşif şapkası
  K(sabit, [P('M62 58 C60 30 66 10 82 10 C90 10 94 15 100 15 C106 15 110 10 118 10 C134 10 140 30 138 58 Z','#D9A566','#A8733A'), P('M69 48 C67 30 72 16 82 14 C77 24 77 36 79 50 Z','#F0CB95',None,.65), S('M92 17 Q100 26 108 17','#8F5F2C',2.400,.6),
    P('M61 46 C84 53 116 53 139 46 L139.500 58 C116 64 84 64 60.500 58 Z','#3A2A55','#231738'), S('M61 47.500 C84 54.500 116 54.500 139 47.500','#6D4C91',1.600,.8),
    P('M34 58 C44 47 60 54 62 56 C84 63 116 63 138 56 C140 54 156 47 166 58 C162 68 140 69 100 69 C60 69 38 68 34 58 Z','#C98F4E','#94612B'), S('M37 57.500 C46 51 58 57 64 59.500 C86 65 114 65 136 59.500 C142 57 154 51 163 57.500','#EFC68C',2,.85),
    E(120,54,5.500,5.500,ALT,ALT2), yildiz(120,54,4,'#7A4A28')]),
  K('sal', [P('M126 52 C134 40 138 24 134 12 C126 22 122 38 122 51 Z','#F2734F','#B3331E'), S('M124.500 51 C128 38 131 26 133 16','#FFD2BF',1.300)], 124, 53, 4, 17)],
 [ # fes
  K(sabit, [P('M70 54 L75 13 C84 8 116 8 125 13 L130 54 C116 61 84 61 70 54 Z','#D8402E','#94170F'), P('M75 52 L79.500 15 L88 12.500 L85.500 56 Z','#F0705C',None,.5), E(100,12.500,25,4.500,'#E85743','#C22D1D'), S('M70.500 51 C84 58 116 58 129.500 51','#6E0F09',2.500,.5), E(100,12,3,2,KURSUN)]),
  K('sal', [S('M100 12 Q124 9 131 20 L133 36',KURSUN,2.300), P('M129.500 34 L136.500 34 L139 52 L128 52 Z','#223258',KURSUN), R(129,32,8,4.500,2,ALT,ALT2)], 118, 11, 5, 20)],
 [ # miğfer
  K('sal', [P('M100 14 C104 -4 126 -8 142 2 C134 4 134 10 138 14 C128 10 116 10 108 18 Z','#E2553F','#9C1C14')], 101, 14, 4, 19),
  K(sabit, [P('M56 60 L54 96 C56 104 62 106 67 102 L68 62 Z M144 60 L146 96 C144 104 138 106 133 102 L132 62 Z','#9AA6B5','#66727F'), S('M56.500 72 L67 72 M56 82 L67 82 M56 92 L67 92 M133 72 L143.500 72 M133 82 L144 82 M133 92 L144 92','#4C5764',1.500,.7),
    P('M53 62 C50 34 74 20 100 10 C126 20 150 34 147 62 C120 54 80 54 53 62 Z','#E6ECF2','#8F9BAA'), P('M63 52 C63 38 76 28 92 20 C80 32 75 42 75 53 Z','#FFFFFF',None,.65), S('M100 12 L100 56 M80 23 C76 34 75 46 75 56 M120 23 C124 34 125 46 125 56','#74808E',1.600,.6),
    P('M51 58 C80 48 120 48 149 58 L149 67 C120 58 80 58 51 67 Z',ALT,ALT2), S('M52 60 C80 50.500 120 50.500 148 60','#FFF0BE',1.400,.9), P('M96 55 L104 55 L103 80 Q100 84 97 80 Z',ALT,ALT2), E(100,56,5,5,'#5FD0C2','#0F766E'), E(98.500,54.500,1.500,1.500,'#FFFFFF',None,.8), E(70,58.500,2.200,2.200,ALTK), E(130,58.500,2.200,2.200,ALTK), E(100,11,3.500,4,ALT,ALT2)])],
 [ # taç
  K(sabit, [P('M60 56 L53 20 L74 36 L84 11 L100 32 L116 11 L126 36 L147 20 L140 56 C116 64 84 64 60 56 Z','#FFE28C','#DE8F22'), P('M63 54 L57.500 27 L72 39 L70 57 Z M88 57 L85 19 L98 36 L97 58.500 Z','#FFF6CF',None,.5),
    P('M59 48 C84 56 116 56 141 48 L140 60 C116 67 84 67 60 60 Z',ALT2,ALTK), S('M59.500 49.500 C84 57.500 116 57.500 140.500 49.500','#FFF0BE',1.500),
    E(53,18,4,4,'#FFF0BE',ALT2), E(84,9,4.500,4.500,'#FFF0BE',ALT2), E(116,9,4.500,4.500,'#FFF0BE',ALT2), E(147,18,4,4,'#FFF0BE',ALT2),
    E(100,44,5.500,7,'#FF7A6B','#B3261E'), E(98.500,41,1.600,2.200,'#FFFFFF',None,.7), E(100,59.500,4,3.300,'#7FE0D3','#0F766E'), E(80,58,3.200,2.800,'#A9C9FF','#2F5FB3'), E(120,58,3.200,2.800,'#A9C9FF','#2F5FB3')]),
  K('parla', [yildiz(66,28,6,'#FFFFFF')], g=.95, tur=26), K('parla', [yildiz(132,40,5,'#FFFFFF')], g=.95, tur=26, faz=.5)],
]

# --- eşyalar: el (158,149) çevresinde
esyalar = [
 [K(sabit, bos_el)],
 [ # pusula
  K(sabit, [E(162,128,5,4.500,ALT2,ALTK), S('M162 124 Q162 116 168 117','#E6B34A',1.800), E(162,148,20,20,ALT,ALT2), E(162,148,16.500,16.500,ALTK), E(162,148,15,15,'#FFFDF3','#EFE2C4'),
    S('M162 135.500 L162 138 M162 158 L162 160.500 M149.500 148 L152 148 M172 148 L174.500 148',KURSUN,1.700), S('M153 139 L154.500 140.500 M171 139 L169.500 140.500 M153 157 L154.500 155.500 M171 157 L169.500 155.500','#A0927A',1.200)]),
  K('ibre', [P('M162 137 L165.500 148 L158.500 148 Z','#F26B52','#C22D1D'), P('M162 159 L165.500 148 L158.500 148 Z','#31456E',KURSUN), E(162,148,2.200,2.200,ALT)], 162, 148, 34, 8),
  K(sabit, [P('M152 141 C156 134 166 133 171 137 C164 137 157 140 154 146 Z','#FFFFFF',None,.75), S('M147 157 Q151 164 157 166',TEN,6), S('M146.500 150 Q149 155 153 157',TEN2,5)])],
 [ # harita
  K(sabit, [P('M140 118 C152 122 170 112 184 117 L187 158 C173 153 155 163 143 159 Z','#FFF0CB','#E2C288'), P('M154 119.500 L157 160 L143 159 L140 118 Z','#C39A5B',None,.22), P('M170 115.500 L173 156 L187 158 L184 117 Z','#C39A5B',None,.22),
    P('M146 128 C151 124 157 127 158 132 C156 137 148 136 146 128 Z M168 121 C174 119 180 122 180 128 C175 131 168 128 168 121 Z','#8CC79A','#5FA878'), S('M150 150 L154 147 M157 145 L161 143 M164 141 L168 141 M171 143 L174 146','#A8683A',2), S('M174 146 L181 153 M181 146 L174 153','#D8402E',2.800),
    R(136,113,52,7,3.500,'#D6AE6E','#A67A3E'), R(140,156,51,7,3.500,'#D6AE6E','#A67A3E'), E(137,116.500,2.800,4.600,DERI,DERI2), E(188,116.500,2.800,4.600,DERI,DERI2), E(141,159.500,2.800,4.600,DERI,DERI2), E(191,159.500,2.800,4.600,DERI,DERI2)]),
  K(sabit, [E(154,157,8,7,TEN,TEN2), S('M149 153.500 L157 153 M149 157.500 L158 157',TENG,1.300,.8)])],
 [ # dürbün (tek gözlü)
  K(sabit, [P('M146 153 L159 141 L166 149 L153 161 Z','#C98F4E','#8A5A2C'), P('M158 142 L177 121 L188 131 L167 150 Z','#5A3A22','#33200F'), P('M161 139 L177 121.500 L180 124.500 L164 142 Z','#9A6A42',None,.7), P('M174.500 120 L180 114 L195 128 L189.500 134 Z',ALT,ALT2), P('M156 140 L160 136.500 L171 147 L167.500 151.500 Z',ALT,ALT2), P('M144 151 L148 147.500 L157 157 L152.500 161.500 Z',ALT,ALT2)]),
  K('sabit', [P('M180 114 C186 110 199 122 195 128 Z','#CFF3FF','#5FB6DD')]),
  K('parla', [yildiz(193,114,8,'#FFFFFF')], g=.95, tur=20),
  K(sabit, el)],
 [ # kupa
  K(sabit, [S('M146 116 C134 114 135 131 150 133 M178 116 C190 114 189 131 174 133',ALT2,4), P('M144 109 L180 109 C181 128 174 140 162 141 C150 140 143 128 144 109 Z','#FFE28C','#DE8F22'), P('M148.500 112 L155 112 C154 124 156 132 160 138 C152 135 148 126 148.500 112 Z','#FFF8DA',None,.75), E(162,109.500,18,3.500,'#FFF0BE',ALT2), yildiz(163.500,123,8,'#B3261E'),
    P('M158.500 140 L165.500 140 L167 150 L157 150 Z',ALT2,ALTK), R(150,160,24,8,2.500,'#7A4A28','#4B2A14'), R(153,150,18,11,2,ALT,ALT2)]),
  K('parla', [yildiz(144,104,6,'#FFFFFF')], g=.95, tur=24), K('parla', [yildiz(184,122,7,'#FFFFFF')], g=.95, tur=24, faz=.5),
  K(sabit, el)],
]
KIYAFET = [('#2FA08F','#0E5F58','#7FD6C6'),('#DE7A5C','#A33E2A','#F8B39C'),('#8763B5','#4F3473','#B99BE0'),('#F2B544','#BF7A17','#FFE09A'),('#34508C','#16244A','#7E9BD8'),('#D4402F','#8E1710','#F58E7C')]

GRUP = {
 'bacakSekil': bacak, 'agizSekil': agiz, 'gozSekil': goz, 'bebekSekil': bebek, 'kirpikSekil': kirpik, 'kapaliSekil': kapali,
 'sacArkaSekil': sac_arka, 'basSekil': kulak+yuz, 'kasSekil': kas, 'sacSekil': perce,
 'kizSacArkaSekil': kiz_sac_arka, 'kizKasSekil': kiz_kas, 'kizKirpikSekil': kiz_kirpik, 'kizSacSekil': kiz_perce, 'kupeSekil': kupe, 'kurdeleSekil': kurdele, 'solKolSekil': sol_kol, 'sagKolSekil': sag_kol, 'pelerinOnSekil': pelerin_on,
 'boyunSekil': [R(91,110,18,18,6,TEN2,TENG)],
}

# ================= ÇIKTI =================
def renk(r):
    if r in (ANA, KOYU, ACIK): return {ANA: '1', KOYU: '2', ACIK: '3'}[r]
    return '0xFF' + r[1:].upper()
def dart():
    o = ["// arac/kasif_ciz.py üretir; elle değiştirme.", "import 'kasif_sekil.dart';", ""]
    def sek(t, g='    '):
        d, r, r2, k, a = t
        e = ''
        if r2: e += f', renk2: {renk(r2)}'
        if k: e += f', kalin: {k:g}'
        if a != 1: e += f', saydam: {a:g}'
        return f"{g}Sekil('{d}',\n{g}    {renk(r)}{e}),"
    def kat(k, g='    '):
        h, s, x, y, gu, t, f = k
        e = ''.join(f', {a}: {v:g}' for a, v in (('x',x),('y',y),('guc',gu),('tur',t),('faz',f)) if v)
        return f"{g}Katman(Hareket.{h}, [\n" + '\n'.join(sek(q, g+'  ') for q in s) + f"\n{g}]{e}),"
    for ad, s in GRUP.items(): o += [f'const {ad} = <Sekil>[', *[sek(q,'  ') for q in s], '];', '']
    for ad, l in (('govdeSekilleri', govdeler), ('sirtSekilleri', ARKA_GOVDE)):
        o += [f'const {ad} = <List<Sekil>>[', *['  [\n'+'\n'.join(sek(q) for q in s)+'\n  ],' if s else '  [],' for s in l], '];', '']
    for ad, l in (('sapkaKatmanlari', sapkalar), ('esyaKatmanlari', esyalar), ('arkaKatmanlari', ARKA)):
        o += [f'const {ad} = <List<Katman>>[', *['  [\n'+'\n'.join(kat(q) for q in s)+'\n  ],' if s else '  [],' for s in l], '];', '']
    o += ['/// Kıyafetlerin ana, koyu ve açık rengi.', 'const kiyafetRenkleri = <List<int>>[', *['  ['+', '.join(renk(c) for c in t)+'],' for t in KIYAFET], '];', '']
    return '\n'.join(o)

# --- tarayıcı önizlemesi: Dart çizeriyle aynı hareket formülleri
class Svg:
    say = 0
    def __init__(s, kiy): Svg.say += 1; s.no = Svg.say; s.k = kiy; s.defs = []; s.o = []
    def c(s, r): return KIYAFET[s.k][(ANA,KOYU,ACIK).index(r)] if r in (ANA,KOYU,ACIK) else r
    def ciz(s, l):
        for d, r, r2, k, a in l:
            f = s.c(r)
            if r2:
                i = f'g{s.no}_{len(s.defs)}'
                s.defs.append(f'<linearGradient id="{i}" x1="0" y1="0" x2="0" y2="1"><stop stop-color="{f}"/><stop offset="1" stop-color="{s.c(r2)}"/></linearGradient>'); f = f'url(#{i})'
            s.o.append(f'<path d="{d}" fill="none" stroke="{f}" stroke-width="{k}" stroke-linecap="round" stroke-linejoin="round" opacity="{a}"/>' if k else f'<path d="{d}" fill="{f}" opacity="{a}"/>')
    def g(s, tr, l, op=1): s.o.append(f'<g transform="{tr}" opacity="{op}">'); s.ciz(l); s.o.append('</g>')
    def kat(s, l, t):
        for h, sk, x, y, gu, tur, faz in l:
            f = t*tur/60+faz; w = math.sin(2*math.pi*f); tr, op = '', 1
            if h == 'don': tr = f'rotate({f*360},{x},{y})'
            elif h in ('sal',): tr = f'rotate({gu*w},{x},{y})'
            elif h == 'ibre': tr = f'rotate({gu*w+gu*.4*math.sin(6*math.pi*f)},{x},{y})'
            elif h == 'kay': tr = f'translate({(f%1)*gu-110},0)'
            elif h == 'yuz': tr = f'translate(0,{gu*w})'
            elif h == 'sag': tr = f'translate({gu*w},0)'
            elif h == 'gemi': tr = f'translate(0,{1.5*math.sin(2*math.pi*f+1)}) rotate({gu*w},{x},{y})'
            elif h == 'parla': op = 1-gu*(.5+.5*w)
            elif h == 'alev': tr = f'translate({x},{y}) scale({1-gu*.5*w},{1+gu*w}) translate({-x},{-y})'
            elif h == 'dalgalan': tr = f'translate({x},{y}) skewY({math.degrees(gu*w)}) scale({1-gu*.4*(1+w)/2},1) translate({-x},{-y})'
            elif h == 'kayan':
                p = f % 1; op = 0 if p > .12 else math.sin(p/.12*math.pi); tr = f'translate({-p*700+60},{p*300-10})'
            s.g(tr, sk, op)
def sahne(sec, t=0, kol=0, goz_k=False, kes=None, hop=0, en=320, kiz=False):
    s = Svg(sec[1]); s.kat(ARKA[sec[3]], t)
    s.g('', [E(160,254,46,6,'#0B1526',None,.28)])
    n_ = math.sin(2*math.pi*t*16/60); b = math.sin(2*math.pi*t*12/60)
    s.o.append(f'<g transform="translate(60,{10-hop})">')
    nefes = f'translate(100,190) scale({1+.006*n_},{1+.012*n_}) translate(-100,-190)'
    if sec[1] == 2: s.g(f'rotate({1.5*b},100,124)', pelerin)
    s.o.append('<!--bacak-->'); s.ciz(bacak)
    bas = f'translate(0,{-1.2*n_}) rotate({2*b},100,122)'
    if kiz: s.saclar = len(s.o)
    s.o.append(f'<g transform="{nefes}">')
    s.o.append('<!--cnt-->'); s.ciz(GRUP['boyunSekil']); s.ciz(govdeler[sec[1]]); 
    if sec[1]==2: s.ciz(pelerin_on)
    s.o.append(f'</g><g transform="translate(0,{-1.2*n_}) rotate({2*b},100,122)">')
    if not kiz: s.ciz(sac_arka)
    s.ciz(GRUP['basSekil']); s.ciz(kiz_kas if kiz else kas); s.ciz(agiz)
    if goz_k: s.ciz(kapali)
    else: s.ciz(goz); s.g(f'translate({1.2*b},0)', bebek); s.ciz(kiz_kirpik if kiz else kirpik)
    if kiz: s.ciz(kupe); s.ciz(kiz_perce); s.ciz(kurdele) if sec[0] == 0 else None
    else: s.ciz(perce)
    s.kat(sapkalar[sec[0]], t); s.o.append('</g>')
    s.g(f'translate(0,{-n_}) rotate({kol+2*n_},79,141)', sol_kol)
    s.o.append(f'<g transform="translate(0,{-n_}) rotate({2.5*b},121,141)">'); s.ciz(sag_kol); s.kat(esyalar[sec[2]], t); s.o.append('</g></g>')
    if kiz:
        u = Svg(sec[1]); u.g(bas, kiz_sac_arka)
        # çanta ve pelerinin önünde, bacak ve gövdenin arkasında
        j = next(j for j, q in enumerate(s.o) if q == '<!--bacak-->'); s.o[j:j] = u.o; s.defs += u.defs
    if sec[1] in (0,1,3):   # çanta en arkada
        i = next(j for j, q in enumerate(s.o) if q.startswith(f'<g transform="translate(60,'))
        u = Svg(sec[1]); u.g(nefes, canta); u.defs = [q.replace('id="','id="c') for q in u.defs]; u.o = [q.replace('url(#','url(#c') for q in u.o]
        s.o[i+1:i+1] = u.o; s.defs += u.defs
    v = kes or '0 0 320 280'; w, h = v.split()[2:]
    return f'<svg width="{en}" height="{en*float(h)/float(w)}" viewBox="{v}" style="border-radius:16px"><defs>{"".join(s.defs)}</defs>{"".join(s.o)}</svg>'

if __name__ == '__main__':
    import os
    kok = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    open(os.path.join(kok, 'lib/kasif_cizim.dart'), 'w', encoding='utf-8').write(dart())
    if len(sys.argv) > 1:
        B = '90 2 140 140'
        h = ''.join(sahne(x, t, k, g, kiz=z) for x, t, k, g, z in [([0,0,1,0],0,0,0,True),([2,1,2,1],4,100,0,True),([4,4,3,2],2,0,0,True),([1,3,0,3],7,100,0,True),([5,5,4,4],9,0,0,True),([3,2,2,0],11,100,1,True)])
        h += '<br>' + ''.join(sahne([i,i,min(i,4),min(i,4)], 3, 0, 0, B, en=e, kiz=z) for i in range(6) for e, z in ((96,True),(44,True)))
        open(sys.argv[1], 'w').write(f'<body style="background:#FBF6EC;margin:10px;width:1000px">{h}')
