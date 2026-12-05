import std/io
import std/grid

std/grid:new(TMPL, size: 256) { v: 0[i64] }
std/grid:new(STR, size: 512) { v: 0[i64] }
std/grid:new(OUT, size: 8192) { v: 0[i64] }
std/grid:new(OK, size: 19) { v: 0[i64] }
std/grid:new(OA, size: 19) { v: 0[i64] }
std/grid:new(OB, size: 19) { v: 0[i64] }
std/grid:new(SO, size: 20) { v: 0[i64] }
std/grid:new(SL, size: 20) { v: 0[i64] }
std/grid:new(ST, size: 10) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// literals
std/grid:stored { TMPL[@as(usize, @intCast(0))].v: 60, TMPL[@as(usize, @intCast(1))].v: 100, TMPL[@as(usize, @intCast(2))].v: 105, TMPL[@as(usize, @intCast(3))].v: 118, TMPL[@as(usize, @intCast(4))].v: 32, TMPL[@as(usize, @intCast(5))].v: 99, TMPL[@as(usize, @intCast(6))].v: 108, TMPL[@as(usize, @intCast(7))].v: 97, TMPL[@as(usize, @intCast(8))].v: 115, TMPL[@as(usize, @intCast(9))].v: 115 }
std/grid:stored { TMPL[@as(usize, @intCast(10))].v: 61, TMPL[@as(usize, @intCast(11))].v: 34, TMPL[@as(usize, @intCast(12))].v: 99, TMPL[@as(usize, @intCast(13))].v: 97, TMPL[@as(usize, @intCast(14))].v: 114, TMPL[@as(usize, @intCast(15))].v: 100, TMPL[@as(usize, @intCast(16))].v: 34, TMPL[@as(usize, @intCast(17))].v: 62, TMPL[@as(usize, @intCast(18))].v: 60, TMPL[@as(usize, @intCast(19))].v: 104 }
std/grid:stored { TMPL[@as(usize, @intCast(20))].v: 49, TMPL[@as(usize, @intCast(21))].v: 62, TMPL[@as(usize, @intCast(22))].v: 123, TMPL[@as(usize, @intCast(23))].v: 123, TMPL[@as(usize, @intCast(24))].v: 116, TMPL[@as(usize, @intCast(25))].v: 105, TMPL[@as(usize, @intCast(26))].v: 116, TMPL[@as(usize, @intCast(27))].v: 108, TMPL[@as(usize, @intCast(28))].v: 101, TMPL[@as(usize, @intCast(29))].v: 125 }
std/grid:stored { TMPL[@as(usize, @intCast(30))].v: 125, TMPL[@as(usize, @intCast(31))].v: 60, TMPL[@as(usize, @intCast(32))].v: 47, TMPL[@as(usize, @intCast(33))].v: 104, TMPL[@as(usize, @intCast(34))].v: 49, TMPL[@as(usize, @intCast(35))].v: 62, TMPL[@as(usize, @intCast(36))].v: 123, TMPL[@as(usize, @intCast(37))].v: 123, TMPL[@as(usize, @intCast(38))].v: 123, TMPL[@as(usize, @intCast(39))].v: 98 }
std/grid:stored { TMPL[@as(usize, @intCast(40))].v: 97, TMPL[@as(usize, @intCast(41))].v: 100, TMPL[@as(usize, @intCast(42))].v: 103, TMPL[@as(usize, @intCast(43))].v: 101, TMPL[@as(usize, @intCast(44))].v: 125, TMPL[@as(usize, @intCast(45))].v: 125, TMPL[@as(usize, @intCast(46))].v: 125, TMPL[@as(usize, @intCast(47))].v: 60, TMPL[@as(usize, @intCast(48))].v: 117, TMPL[@as(usize, @intCast(49))].v: 108 }
std/grid:stored { TMPL[@as(usize, @intCast(50))].v: 62, TMPL[@as(usize, @intCast(51))].v: 123, TMPL[@as(usize, @intCast(52))].v: 37, TMPL[@as(usize, @intCast(53))].v: 102, TMPL[@as(usize, @intCast(54))].v: 111, TMPL[@as(usize, @intCast(55))].v: 114, TMPL[@as(usize, @intCast(56))].v: 32, TMPL[@as(usize, @intCast(57))].v: 105, TMPL[@as(usize, @intCast(58))].v: 116, TMPL[@as(usize, @intCast(59))].v: 101 }
std/grid:stored { TMPL[@as(usize, @intCast(60))].v: 109, TMPL[@as(usize, @intCast(61))].v: 37, TMPL[@as(usize, @intCast(62))].v: 125, TMPL[@as(usize, @intCast(63))].v: 60, TMPL[@as(usize, @intCast(64))].v: 108, TMPL[@as(usize, @intCast(65))].v: 105, TMPL[@as(usize, @intCast(66))].v: 32, TMPL[@as(usize, @intCast(67))].v: 99, TMPL[@as(usize, @intCast(68))].v: 108, TMPL[@as(usize, @intCast(69))].v: 97 }
std/grid:stored { TMPL[@as(usize, @intCast(70))].v: 115, TMPL[@as(usize, @intCast(71))].v: 115, TMPL[@as(usize, @intCast(72))].v: 61, TMPL[@as(usize, @intCast(73))].v: 34, TMPL[@as(usize, @intCast(74))].v: 123, TMPL[@as(usize, @intCast(75))].v: 37, TMPL[@as(usize, @intCast(76))].v: 105, TMPL[@as(usize, @intCast(77))].v: 102, TMPL[@as(usize, @intCast(78))].v: 32, TMPL[@as(usize, @intCast(79))].v: 102 }
std/grid:stored { TMPL[@as(usize, @intCast(80))].v: 101, TMPL[@as(usize, @intCast(81))].v: 97, TMPL[@as(usize, @intCast(82))].v: 116, TMPL[@as(usize, @intCast(83))].v: 117, TMPL[@as(usize, @intCast(84))].v: 114, TMPL[@as(usize, @intCast(85))].v: 101, TMPL[@as(usize, @intCast(86))].v: 100, TMPL[@as(usize, @intCast(87))].v: 37, TMPL[@as(usize, @intCast(88))].v: 125, TMPL[@as(usize, @intCast(89))].v: 104 }
std/grid:stored { TMPL[@as(usize, @intCast(90))].v: 111, TMPL[@as(usize, @intCast(91))].v: 116, TMPL[@as(usize, @intCast(92))].v: 123, TMPL[@as(usize, @intCast(93))].v: 37, TMPL[@as(usize, @intCast(94))].v: 101, TMPL[@as(usize, @intCast(95))].v: 108, TMPL[@as(usize, @intCast(96))].v: 115, TMPL[@as(usize, @intCast(97))].v: 101, TMPL[@as(usize, @intCast(98))].v: 37, TMPL[@as(usize, @intCast(99))].v: 125 }
std/grid:stored { TMPL[@as(usize, @intCast(100))].v: 115, TMPL[@as(usize, @intCast(101))].v: 116, TMPL[@as(usize, @intCast(102))].v: 100, TMPL[@as(usize, @intCast(103))].v: 123, TMPL[@as(usize, @intCast(104))].v: 37, TMPL[@as(usize, @intCast(105))].v: 101, TMPL[@as(usize, @intCast(106))].v: 110, TMPL[@as(usize, @intCast(107))].v: 100, TMPL[@as(usize, @intCast(108))].v: 105, TMPL[@as(usize, @intCast(109))].v: 102 }
std/grid:stored { TMPL[@as(usize, @intCast(110))].v: 37, TMPL[@as(usize, @intCast(111))].v: 125, TMPL[@as(usize, @intCast(112))].v: 34, TMPL[@as(usize, @intCast(113))].v: 62, TMPL[@as(usize, @intCast(114))].v: 60, TMPL[@as(usize, @intCast(115))].v: 115, TMPL[@as(usize, @intCast(116))].v: 112, TMPL[@as(usize, @intCast(117))].v: 97, TMPL[@as(usize, @intCast(118))].v: 110, TMPL[@as(usize, @intCast(119))].v: 62 }
std/grid:stored { TMPL[@as(usize, @intCast(120))].v: 123, TMPL[@as(usize, @intCast(121))].v: 123, TMPL[@as(usize, @intCast(122))].v: 110, TMPL[@as(usize, @intCast(123))].v: 97, TMPL[@as(usize, @intCast(124))].v: 109, TMPL[@as(usize, @intCast(125))].v: 101, TMPL[@as(usize, @intCast(126))].v: 125, TMPL[@as(usize, @intCast(127))].v: 125, TMPL[@as(usize, @intCast(128))].v: 60, TMPL[@as(usize, @intCast(129))].v: 47 }
std/grid:stored { TMPL[@as(usize, @intCast(130))].v: 115, TMPL[@as(usize, @intCast(131))].v: 112, TMPL[@as(usize, @intCast(132))].v: 97, TMPL[@as(usize, @intCast(133))].v: 110, TMPL[@as(usize, @intCast(134))].v: 62, TMPL[@as(usize, @intCast(135))].v: 60, TMPL[@as(usize, @intCast(136))].v: 101, TMPL[@as(usize, @intCast(137))].v: 109, TMPL[@as(usize, @intCast(138))].v: 62, TMPL[@as(usize, @intCast(139))].v: 123 }
std/grid:stored { TMPL[@as(usize, @intCast(140))].v: 123, TMPL[@as(usize, @intCast(141))].v: 100, TMPL[@as(usize, @intCast(142))].v: 101, TMPL[@as(usize, @intCast(143))].v: 115, TMPL[@as(usize, @intCast(144))].v: 99, TMPL[@as(usize, @intCast(145))].v: 125, TMPL[@as(usize, @intCast(146))].v: 125, TMPL[@as(usize, @intCast(147))].v: 60, TMPL[@as(usize, @intCast(148))].v: 47, TMPL[@as(usize, @intCast(149))].v: 101 }
std/grid:stored { TMPL[@as(usize, @intCast(150))].v: 109, TMPL[@as(usize, @intCast(151))].v: 62, TMPL[@as(usize, @intCast(152))].v: 60, TMPL[@as(usize, @intCast(153))].v: 47, TMPL[@as(usize, @intCast(154))].v: 108, TMPL[@as(usize, @intCast(155))].v: 105, TMPL[@as(usize, @intCast(156))].v: 62, TMPL[@as(usize, @intCast(157))].v: 123, TMPL[@as(usize, @intCast(158))].v: 37, TMPL[@as(usize, @intCast(159))].v: 101 }
std/grid:stored { TMPL[@as(usize, @intCast(160))].v: 110, TMPL[@as(usize, @intCast(161))].v: 100, TMPL[@as(usize, @intCast(162))].v: 102, TMPL[@as(usize, @intCast(163))].v: 111, TMPL[@as(usize, @intCast(164))].v: 114, TMPL[@as(usize, @intCast(165))].v: 37, TMPL[@as(usize, @intCast(166))].v: 125, TMPL[@as(usize, @intCast(167))].v: 60, TMPL[@as(usize, @intCast(168))].v: 47, TMPL[@as(usize, @intCast(169))].v: 117 }
std/grid:stored { TMPL[@as(usize, @intCast(170))].v: 108, TMPL[@as(usize, @intCast(171))].v: 62, TMPL[@as(usize, @intCast(172))].v: 60, TMPL[@as(usize, @intCast(173))].v: 47, TMPL[@as(usize, @intCast(174))].v: 100, TMPL[@as(usize, @intCast(175))].v: 105, TMPL[@as(usize, @intCast(176))].v: 118, TMPL[@as(usize, @intCast(177))].v: 62 }
std/grid:stored { STR[@as(usize, @intCast(0))].v: 88, STR[@as(usize, @intCast(1))].v: 117, STR[@as(usize, @intCast(2))].v: 32, STR[@as(usize, @intCast(3))].v: 60, STR[@as(usize, @intCast(4))].v: 70, STR[@as(usize, @intCast(5))].v: 97, STR[@as(usize, @intCast(6))].v: 115, STR[@as(usize, @intCast(7))].v: 116, STR[@as(usize, @intCast(8))].v: 62, STR[@as(usize, @intCast(9))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(10))].v: 38, STR[@as(usize, @intCast(11))].v: 32, STR[@as(usize, @intCast(12))].v: 83, STR[@as(usize, @intCast(13))].v: 97, STR[@as(usize, @intCast(14))].v: 102, STR[@as(usize, @intCast(15))].v: 101, STR[@as(usize, @intCast(16))].v: 66, STR[@as(usize, @intCast(17))].v: 101, STR[@as(usize, @intCast(18))].v: 110, STR[@as(usize, @intCast(19))].v: 99 }
std/grid:stored { STR[@as(usize, @intCast(20))].v: 104, STR[@as(usize, @intCast(21))].v: 32, STR[@as(usize, @intCast(22))].v: 34, STR[@as(usize, @intCast(23))].v: 83, STR[@as(usize, @intCast(24))].v: 117, STR[@as(usize, @intCast(25))].v: 105, STR[@as(usize, @intCast(26))].v: 116, STR[@as(usize, @intCast(27))].v: 101, STR[@as(usize, @intCast(28))].v: 34, STR[@as(usize, @intCast(29))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(30))].v: 39, STR[@as(usize, @intCast(31))].v: 118, STR[@as(usize, @intCast(32))].v: 49, STR[@as(usize, @intCast(33))].v: 39, STR[@as(usize, @intCast(34))].v: 82, STR[@as(usize, @intCast(35))].v: 101, STR[@as(usize, @intCast(36))].v: 108, STR[@as(usize, @intCast(37))].v: 101, STR[@as(usize, @intCast(38))].v: 97, STR[@as(usize, @intCast(39))].v: 115 }
std/grid:stored { STR[@as(usize, @intCast(40))].v: 101, STR[@as(usize, @intCast(41))].v: 32, STR[@as(usize, @intCast(42))].v: 38, STR[@as(usize, @intCast(43))].v: 32, STR[@as(usize, @intCast(44))].v: 78, STR[@as(usize, @intCast(45))].v: 111, STR[@as(usize, @intCast(46))].v: 116, STR[@as(usize, @intCast(47))].v: 101, STR[@as(usize, @intCast(48))].v: 115, STR[@as(usize, @intCast(49))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(50))].v: 60, STR[@as(usize, @intCast(51))].v: 50, STR[@as(usize, @intCast(52))].v: 48, STR[@as(usize, @intCast(53))].v: 50, STR[@as(usize, @intCast(54))].v: 54, STR[@as(usize, @intCast(55))].v: 62, STR[@as(usize, @intCast(56))].v: 67, STR[@as(usize, @intCast(57))].v: 111, STR[@as(usize, @intCast(58))].v: 114, STR[@as(usize, @intCast(59))].v: 101 }
std/grid:stored { STR[@as(usize, @intCast(60))].v: 32, STR[@as(usize, @intCast(61))].v: 47, STR[@as(usize, @intCast(62))].v: 32, STR[@as(usize, @intCast(63))].v: 69, STR[@as(usize, @intCast(64))].v: 110, STR[@as(usize, @intCast(65))].v: 103, STR[@as(usize, @intCast(66))].v: 105, STR[@as(usize, @intCast(67))].v: 110, STR[@as(usize, @intCast(68))].v: 101, STR[@as(usize, @intCast(69))].v: 60 }
std/grid:stored { STR[@as(usize, @intCast(70))].v: 98, STR[@as(usize, @intCast(71))].v: 62, STR[@as(usize, @intCast(72))].v: 80, STR[@as(usize, @intCast(73))].v: 82, STR[@as(usize, @intCast(74))].v: 79, STR[@as(usize, @intCast(75))].v: 60, STR[@as(usize, @intCast(76))].v: 47, STR[@as(usize, @intCast(77))].v: 98, STR[@as(usize, @intCast(78))].v: 62, STR[@as(usize, @intCast(79))].v: 60 }
std/grid:stored { STR[@as(usize, @intCast(80))].v: 105, STR[@as(usize, @intCast(81))].v: 62, STR[@as(usize, @intCast(82))].v: 76, STR[@as(usize, @intCast(83))].v: 84, STR[@as(usize, @intCast(84))].v: 83, STR[@as(usize, @intCast(85))].v: 60, STR[@as(usize, @intCast(86))].v: 47, STR[@as(usize, @intCast(87))].v: 105, STR[@as(usize, @intCast(88))].v: 62, STR[@as(usize, @intCast(89))].v: 60 }
std/grid:stored { STR[@as(usize, @intCast(90))].v: 115, STR[@as(usize, @intCast(91))].v: 112, STR[@as(usize, @intCast(92))].v: 97, STR[@as(usize, @intCast(93))].v: 110, STR[@as(usize, @intCast(94))].v: 62, STR[@as(usize, @intCast(95))].v: 78, STR[@as(usize, @intCast(96))].v: 69, STR[@as(usize, @intCast(97))].v: 87, STR[@as(usize, @intCast(98))].v: 60, STR[@as(usize, @intCast(99))].v: 47 }
std/grid:stored { STR[@as(usize, @intCast(100))].v: 115, STR[@as(usize, @intCast(101))].v: 112, STR[@as(usize, @intCast(102))].v: 97, STR[@as(usize, @intCast(103))].v: 110, STR[@as(usize, @intCast(104))].v: 62, STR[@as(usize, @intCast(105))].v: 60, STR[@as(usize, @intCast(106))].v: 98, STR[@as(usize, @intCast(107))].v: 62, STR[@as(usize, @intCast(108))].v: 79, STR[@as(usize, @intCast(109))].v: 75 }
std/grid:stored { STR[@as(usize, @intCast(110))].v: 60, STR[@as(usize, @intCast(111))].v: 47, STR[@as(usize, @intCast(112))].v: 98, STR[@as(usize, @intCast(113))].v: 62, STR[@as(usize, @intCast(114))].v: 73, STR[@as(usize, @intCast(115))].v: 116, STR[@as(usize, @intCast(116))].v: 101, STR[@as(usize, @intCast(117))].v: 109, STR[@as(usize, @intCast(118))].v: 32, STR[@as(usize, @intCast(119))].v: 60 }
std/grid:stored { STR[@as(usize, @intCast(120))].v: 97, STR[@as(usize, @intCast(121))].v: 108, STR[@as(usize, @intCast(122))].v: 112, STR[@as(usize, @intCast(123))].v: 104, STR[@as(usize, @intCast(124))].v: 97, STR[@as(usize, @intCast(125))].v: 62, STR[@as(usize, @intCast(126))].v: 32, STR[@as(usize, @intCast(127))].v: 38, STR[@as(usize, @intCast(128))].v: 32, STR[@as(usize, @intCast(129))].v: 49 }
std/grid:stored { STR[@as(usize, @intCast(130))].v: 87, STR[@as(usize, @intCast(131))].v: 105, STR[@as(usize, @intCast(132))].v: 100, STR[@as(usize, @intCast(133))].v: 103, STR[@as(usize, @intCast(134))].v: 101, STR[@as(usize, @intCast(135))].v: 116, STR[@as(usize, @intCast(136))].v: 32, STR[@as(usize, @intCast(137))].v: 34, STR[@as(usize, @intCast(138))].v: 98, STR[@as(usize, @intCast(139))].v: 101 }
std/grid:stored { STR[@as(usize, @intCast(140))].v: 116, STR[@as(usize, @intCast(141))].v: 97, STR[@as(usize, @intCast(142))].v: 34, STR[@as(usize, @intCast(143))].v: 78, STR[@as(usize, @intCast(144))].v: 111, STR[@as(usize, @intCast(145))].v: 100, STR[@as(usize, @intCast(146))].v: 101, STR[@as(usize, @intCast(147))].v: 32, STR[@as(usize, @intCast(148))].v: 39, STR[@as(usize, @intCast(149))].v: 103 }
std/grid:stored { STR[@as(usize, @intCast(150))].v: 97, STR[@as(usize, @intCast(151))].v: 109, STR[@as(usize, @intCast(152))].v: 109, STR[@as(usize, @intCast(153))].v: 97, STR[@as(usize, @intCast(154))].v: 39, STR[@as(usize, @intCast(155))].v: 32, STR[@as(usize, @intCast(156))].v: 62, STR[@as(usize, @intCast(157))].v: 32, STR[@as(usize, @intCast(158))].v: 48, STR[@as(usize, @intCast(159))].v: 67 }
std/grid:stored { STR[@as(usize, @intCast(160))].v: 97, STR[@as(usize, @intCast(161))].v: 99, STR[@as(usize, @intCast(162))].v: 104, STR[@as(usize, @intCast(163))].v: 101, STR[@as(usize, @intCast(164))].v: 32, STR[@as(usize, @intCast(165))].v: 38, STR[@as(usize, @intCast(166))].v: 32, STR[@as(usize, @intCast(167))].v: 80, STR[@as(usize, @intCast(168))].v: 111, STR[@as(usize, @intCast(169))].v: 111 }
std/grid:stored { STR[@as(usize, @intCast(170))].v: 108, STR[@as(usize, @intCast(171))].v: 82, STR[@as(usize, @intCast(172))].v: 111, STR[@as(usize, @intCast(173))].v: 117, STR[@as(usize, @intCast(174))].v: 116, STR[@as(usize, @intCast(175))].v: 101, STR[@as(usize, @intCast(176))].v: 114, STR[@as(usize, @intCast(177))].v: 32, STR[@as(usize, @intCast(178))].v: 60, STR[@as(usize, @intCast(179))].v: 118 }
std/grid:stored { STR[@as(usize, @intCast(180))].v: 50, STR[@as(usize, @intCast(181))].v: 62, STR[@as(usize, @intCast(182))].v: 67, STR[@as(usize, @intCast(183))].v: 111, STR[@as(usize, @intCast(184))].v: 100, STR[@as(usize, @intCast(185))].v: 101, STR[@as(usize, @intCast(186))].v: 99, STR[@as(usize, @intCast(187))].v: 32, STR[@as(usize, @intCast(188))].v: 34, STR[@as(usize, @intCast(189))].v: 108 }
std/grid:stored { STR[@as(usize, @intCast(190))].v: 122, STR[@as(usize, @intCast(191))].v: 52, STR[@as(usize, @intCast(192))].v: 34, STR[@as(usize, @intCast(193))].v: 80, STR[@as(usize, @intCast(194))].v: 97, STR[@as(usize, @intCast(195))].v: 114, STR[@as(usize, @intCast(196))].v: 115, STR[@as(usize, @intCast(197))].v: 101, STR[@as(usize, @intCast(198))].v: 114, STR[@as(usize, @intCast(199))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(200))].v: 39, STR[@as(usize, @intCast(201))].v: 97, STR[@as(usize, @intCast(202))].v: 115, STR[@as(usize, @intCast(203))].v: 116, STR[@as(usize, @intCast(204))].v: 39, STR[@as(usize, @intCast(205))].v: 69, STR[@as(usize, @intCast(206))].v: 110, STR[@as(usize, @intCast(207))].v: 103, STR[@as(usize, @intCast(208))].v: 105, STR[@as(usize, @intCast(209))].v: 110 }
std/grid:stored { STR[@as(usize, @intCast(210))].v: 101, STR[@as(usize, @intCast(211))].v: 32, STR[@as(usize, @intCast(212))].v: 60, STR[@as(usize, @intCast(213))].v: 99, STR[@as(usize, @intCast(214))].v: 111, STR[@as(usize, @intCast(215))].v: 114, STR[@as(usize, @intCast(216))].v: 101, STR[@as(usize, @intCast(217))].v: 62, STR[@as(usize, @intCast(218))].v: 97, STR[@as(usize, @intCast(219))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(220))].v: 60, STR[@as(usize, @intCast(221))].v: 32, STR[@as(usize, @intCast(222))].v: 98, STR[@as(usize, @intCast(223))].v: 32, STR[@as(usize, @intCast(224))].v: 38, STR[@as(usize, @intCast(225))].v: 38, STR[@as(usize, @intCast(226))].v: 32, STR[@as(usize, @intCast(227))].v: 99, STR[@as(usize, @intCast(228))].v: 32, STR[@as(usize, @intCast(229))].v: 62 }
std/grid:stored { STR[@as(usize, @intCast(230))].v: 32, STR[@as(usize, @intCast(231))].v: 100, STR[@as(usize, @intCast(232))].v: 113, STR[@as(usize, @intCast(233))].v: 117, STR[@as(usize, @intCast(234))].v: 111, STR[@as(usize, @intCast(235))].v: 116, STR[@as(usize, @intCast(236))].v: 101, STR[@as(usize, @intCast(237))].v: 32, STR[@as(usize, @intCast(238))].v: 34, STR[@as(usize, @intCast(239))].v: 104 }
std/grid:stored { STR[@as(usize, @intCast(240))].v: 101, STR[@as(usize, @intCast(241))].v: 114, STR[@as(usize, @intCast(242))].v: 101, STR[@as(usize, @intCast(243))].v: 34, STR[@as(usize, @intCast(244))].v: 32, STR[@as(usize, @intCast(245))].v: 38, STR[@as(usize, @intCast(246))].v: 32, STR[@as(usize, @intCast(247))].v: 39, STR[@as(usize, @intCast(248))].v: 116, STR[@as(usize, @intCast(249))].v: 104 }
std/grid:stored { STR[@as(usize, @intCast(250))].v: 101, STR[@as(usize, @intCast(251))].v: 114, STR[@as(usize, @intCast(252))].v: 101, STR[@as(usize, @intCast(253))].v: 39, STR[@as(usize, @intCast(254))].v: 112, STR[@as(usize, @intCast(255))].v: 108, STR[@as(usize, @intCast(256))].v: 97, STR[@as(usize, @intCast(257))].v: 105, STR[@as(usize, @intCast(258))].v: 110, STR[@as(usize, @intCast(259))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(260))].v: 102, STR[@as(usize, @intCast(261))].v: 97, STR[@as(usize, @intCast(262))].v: 115, STR[@as(usize, @intCast(263))].v: 116, STR[@as(usize, @intCast(264))].v: 32, STR[@as(usize, @intCast(265))].v: 112, STR[@as(usize, @intCast(266))].v: 97, STR[@as(usize, @intCast(267))].v: 116, STR[@as(usize, @intCast(268))].v: 104, STR[@as(usize, @intCast(269))].v: 120 }
std/grid:stored { STR[@as(usize, @intCast(270))].v: 32, STR[@as(usize, @intCast(271))].v: 38, STR[@as(usize, @intCast(272))].v: 32, STR[@as(usize, @intCast(273))].v: 121, STR[@as(usize, @intCast(274))].v: 32, STR[@as(usize, @intCast(275))].v: 60, STR[@as(usize, @intCast(276))].v: 32, STR[@as(usize, @intCast(277))].v: 122 }
std/grid:stored { SO[0].v: 0, SO[1].v: 16, SO[2].v: 34, SO[3].v: 56, SO[4].v: 69, SO[5].v: 79, SO[6].v: 89, SO[7].v: 105, SO[8].v: 114, SO[9].v: 130, SO[10].v: 143, SO[11].v: 159, SO[12].v: 171, SO[13].v: 182, SO[14].v: 193, SO[15].v: 205, SO[16].v: 218, SO[17].v: 232, SO[18].v: 254, SO[19].v: 269, SL[0].v: 16, SL[1].v: 18, SL[2].v: 22, SL[3].v: 13, SL[4].v: 10, SL[5].v: 10, SL[6].v: 16, SL[7].v: 9, SL[8].v: 16, SL[9].v: 13, SL[10].v: 16, SL[11].v: 12, SL[12].v: 11, SL[13].v: 11, SL[14].v: 12, SL[15].v: 13, SL[16].v: 14, SL[17].v: 22, SL[18].v: 15, SL[19].v: 9, ST[3].v: 12, ST[8].v: 0, ST[9].v: 0 }
std/grid:stored { OK[0].v: 0, OK[1].v: 1, OK[2].v: 0, OK[3].v: 2, OK[4].v: 0, OK[5].v: 3, OK[6].v: 0, OK[7].v: 5, OK[8].v: 0, OK[9].v: 6, OK[10].v: 0, OK[11].v: 7, OK[12].v: 0, OK[13].v: 1, OK[14].v: 0, OK[15].v: 1, OK[16].v: 0, OK[17].v: 4, OK[18].v: 0 }
std/grid:stored { OA[0].v: 0, OA[1].v: 0, OA[2].v: 31, OA[3].v: 1, OA[4].v: 47, OA[5].v: 18, OA[6].v: 63, OA[7].v: 10, OA[8].v: 89, OA[9].v: 11, OA[10].v: 100, OA[11].v: 0, OA[12].v: 112, OA[13].v: 2, OA[14].v: 128, OA[15].v: 3, OA[16].v: 147, OA[17].v: 6, OA[18].v: 167 }
std/grid:stored { OB[0].v: 22, OB[1].v: 0, OB[2].v: 5, OB[3].v: 0, OB[4].v: 4, OB[5].v: 0, OB[6].v: 11, OB[7].v: 0, OB[8].v: 3, OB[9].v: 0, OB[10].v: 3, OB[11].v: 0, OB[12].v: 8, OB[13].v: 0, OB[14].v: 11, OB[15].v: 0, OB[16].v: 10, OB[17].v: 0, OB[18].v: 11 }
// ST: 0=olen 4=h 5=rnd 6=page 7=stridx 8=total_bytes 9=ck
// string groups: title 0-3, badge 4-7, name 8-15, desc 16-19

pub tor pushb { byte: i64 } -> i64
pushb = std/grid:stored { OUT[@as(usize, @intCast(ST[0].v))].v: byte, ST[0].v: ST[0].v + 1 }
    |> ret0(): _ -> 0

// emitr{a,b}: raw copy TMPL[a..a+b) -> OUT
pub tor emitr { a: i64, b: i64 } -> i64
emitr = if(b <= 0)
| then -> 0
| else
    |> idv(v: TMPL[@as(usize, @intCast(a))].v): ch
    |> pushb(byte: ch): _
    |> emitr(a: a + 1, b: b - 1): r -> r

// escmap{ch}: push escaped bytes for ch
// emitrstr{a,b}: raw copy STR[a..a+b) -> OUT
pub tor emitrstr { a: i64, b: i64 } -> i64
emitrstr = if(b <= 0)
| then -> 0
| else
    |> idv(v: STR[@as(usize, @intCast(a))].v): ch
    |> pushb(byte: ch): _
    |> emitrstr(a: a + 1, b: b - 1): r -> r

pub tor escmap { ch: i64 } -> i64
escmap = if(ch == 38)
| then
    |> pushb(byte: 38): _
    |> pushb(byte: 97): _
    |> pushb(byte: 109): _
    |> pushb(byte: 112): _
    |> pushb(byte: 59): _
    |> ret0(): _ -> 0
| else
    |> esc2(ch): _
    |> ret0(): _ -> 0

pub tor esc2 { ch: i64 } -> i64
esc2 = if(ch == 60)
| then
    |> pushb(byte: 38): _
    |> pushb(byte: 108): _
    |> pushb(byte: 116): _
    |> pushb(byte: 59): _
    |> ret0(): _ -> 0
| else
    |> esc3(ch): _
    |> ret0(): _ -> 0

pub tor esc3 { ch: i64 } -> i64
esc3 = if(ch == 62)
| then
    |> pushb(byte: 38): _
    |> pushb(byte: 103): _
    |> pushb(byte: 116): _
    |> pushb(byte: 59): _
    |> ret0(): _ -> 0
| else
    |> esc4(ch): _
    |> ret0(): _ -> 0

pub tor esc4 { ch: i64 } -> i64
esc4 = if(ch == 34)
| then
    |> pushb(byte: 38): _
    |> pushb(byte: 113): _
    |> pushb(byte: 117): _
    |> pushb(byte: 111): _
    |> pushb(byte: 116): _
    |> pushb(byte: 59): _
    |> ret0(): _ -> 0
| else
    |> esc5(ch): _
    |> ret0(): _ -> 0

pub tor esc5 { ch: i64 } -> i64
esc5 = if(ch == 39)
| then
    |> pushb(byte: 38): _
    |> pushb(byte: 35): _
    |> pushb(byte: 51): _
    |> pushb(byte: 57): _
    |> pushb(byte: 59): _
    |> ret0(): _ -> 0
| else
    |> pushb(byte: ch): _
    |> ret0(): _ -> 0

// emitesc{si}: escape STR[SO[si]..+SL[si]) -> OUT
pub tor emitesc { si: i64, k: i64 } -> i64
emitesc = if(k >= SL[@as(usize, @intCast(si))].v)
| then -> 0
| else
    |> idv(v: STR[@as(usize, @intCast(SO[@as(usize, @intCast(si))].v + k))].v): ch
    |> escmap(ch): _
    |> emitesc(si, k: k + 1): r -> r

// ---- op dispatch: pc in ST[1]; state rnd=ST[5] page=ST[6] ----
pub tor pstep { pc: i64 } -> i64
pstep = if(pc >= 19)
| then -> 0
| else
    |> idv(v: OK[@as(usize, @intCast(pc))].v): op
    |> idv(v: OA[@as(usize, @intCast(pc))].v): a
    |> idv(v: OB[@as(usize, @intCast(pc))].v): b
    |> disp(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor disp { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp = if(op == 0)
| then
    |> emitr(a, b): _
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0
| else
    |> disp1(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor disp1 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp1 = if(op == 1)
| then
    |> varop(a): _
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0
| else
    |> disp2(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor disp2 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp2 = if(op == 2)
| then
    |> badgeop(a): _
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0
| else
    |> disp3(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor disp3 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp3 = if(op == 3)
| then
    |> ife3(a, pc): _
    |> ret0(): _ -> 0
| else
    |> disp4(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor ife3 { a: i64, pc: i64 } -> i64
ife3 = if(ST[3].v == 0)
| then
    |> pstep(pc: a): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { ST[2].v: 0 }
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0

pub tor disp4 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp4 = if(op == 4)
| then
    |> idv(v: ST[2].v + 1): ni
    |> std/grid:stored { ST[2].v: ni }
    |> ife4(ni, a, pc): _
    |> ret0(): _ -> 0
| else
    |> disp5(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor ife4 { ni: i64, a: i64, pc: i64 } -> i64
ife4 = if(ni < ST[3].v)
| then
    |> pstep(pc: a): _
    |> ret0(): _ -> 0
| else
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0

pub tor disp5 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp5 = if(op == 5)
| then
    |> idv(v: @rem(ST[5].v + ST[6].v + ST[2].v, 3)): m
    |> ife5(m, a, pc): _
    |> ret0(): _ -> 0
| else
    |> disp6(op, a, b, pc): _
    |> ret0(): _ -> 0

pub tor ife5 { m: i64, a: i64, pc: i64 } -> i64
ife5 = if(m == 0)
| then
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0
| else
    |> pstep(pc: a): _
    |> ret0(): _ -> 0

pub tor disp6 { op: i64, a: i64, b: i64, pc: i64 } -> i64
disp6 = if(op == 6)
| then
    |> pstep(pc: a): _
    |> ret0(): _ -> 0
| else
    |> pstep(pc: pc + 1): _
    |> ret0(): _ -> 0

// varop{a}: emit_esc for {{var}} — a: 0=title 2=name 3=desc
pub tor varop { a: i64 } -> i64
varop = if(a == 0)
| then
    |> idv(v: @rem(ST[5].v + ST[6].v, 4)): ti
    |> std/grid:stored { ST[7].v: ti }
    |> emitesc(si: ti, k: 0): _
    |> ret0(): _ -> 0
| else
    |> varop2(a): _
    |> ret0(): _ -> 0

pub tor varop2 { a: i64 } -> i64
varop2 = if(a == 2)
| then
    |> idv(v: @rem(ST[6].v + ST[2].v + ST[5].v, 8)): ni
    |> std/grid:stored { ST[7].v: 8 + ni }
    |> emitesc(si: ST[7].v, k: 0): _
    |> ret0(): _ -> 0
| else
    |> varop3(a): _
    |> ret0(): _ -> 0

pub tor varop3 { a: i64 } -> i64
varop3 = if(a == 3)
| then
    |> idv(v: @rem(ST[6].v * 3 + ST[2].v + ST[5].v, 4)): di
    |> std/grid:stored { ST[7].v: 16 + di }
    |> emitesc(si: ST[7].v, k: 0): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// badgeop{a}: a==1 -> emit_raw badges[(rnd*3+page)&3] -> STR idx 4-7
pub tor badgeop { a: i64 } -> i64
badgeop = if(a == 1)
| then
    |> idv(v: @rem(ST[5].v * 3 + ST[6].v, 4)): bi
    |> std/grid:stored { ST[7].v: 4 + bi }
    |> emitrstr(a: SO[@as(usize, @intCast(ST[7].v))].v, b: SL[@as(usize, @intCast(ST[7].v))].v): _
    |> ret0(): _ -> 0
| else
    |> ret0(): _ -> 0

// ---- page + rnd drivers ----
pub tor pagei { page: i64, rnd: i64 } -> i64
pagei = if(page >= 25)
| then -> 0
| else
    |> std/grid:stored { ST[0].v: 0, ST[1].v: 0, ST[2].v: 0, ST[3].v: 12, ST[5].v: rnd, ST[6].v: page }
    |> pstep(pc: 0): _
    |> hashp(page, rnd): _
    |> pagei(page: page + 1, rnd): r -> r

pub tor hashp { page: i64, rnd: i64 } -> i64
hashp = idv(v: ST[0].v): olen
    |> std/grid:stored { ST[4].v: 0 }
    |> hloop(j: 0, olen): _
    |> ckacc(d: 0): _
    |> ret0(): _ -> 0

pub tor hloop { j: i64, olen: i64 } -> i64
hloop = if(j >= olen)
| then -> 0
| else
    |> idv(v: @rem(ST[4].v * 131 + OUT[@as(usize, @intCast(j))].v, 1000000007)): nh
    |> std/grid:stored { ST[4].v: nh }
    |> hloop(j: j + 1, olen): r -> r

pub tor ckacc { d: i64 } -> i64
ckacc = idv(v: ST[8].v + ST[0].v): nt
    |> std/grid:stored { ST[8].v: nt }
    |> idv(v: @rem(ST[9].v * 31 + ST[4].v, 1000000007)): nc
    |> std/grid:stored { ST[9].v: nc }
    |> ret0(): _ -> 0

pub tor rndi { rnd: i64 } -> i64
rndi = if(rnd >= 400)
| then -> 0
| else
    |> pagei(page: 0, rnd): _
    |> rndi(rnd: rnd + 1): r -> r

rndi(rnd: 0): _
|> std/io:print.ln("{{ ST[8].v:d }}")
|> std/io:print.ln("{{ ST[9].v:d }}")
