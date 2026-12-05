import std/io
import std/grid

std/grid:new(BLK, size: 786560) { v: 0[i64] }
std/grid:new(CMP, size: 40000) { v: 0[i64] }
std/grid:new(HT, size: 4096) { v: 0[i64] }
std/grid:new(STR, size: 512) { v: 0[i64] }
std/grid:new(PO, size: 6) { v: 0[i64] }
std/grid:new(PL, size: 6) { v: 0[i64] }
std/grid:new(ST, size: 16) { v: 0[i64] }
std/grid:new(HH, size: 24) { v: 0[i64] }

pub tor ret0 {} -> i64
ret0 -> 0
pub tor idv { v: i64 } -> i64
idv -> v

// ST: 0=rng 1=blk_idx 2=src_len(write pos) 3=loop i 4=tmp 5=clen 6=h
//     7=ip 8=anchor 9=op 10=seq 11=ref 12=mlen 13=lit_len 14=tok 15=off
std/grid:stored { ST[0].v: 135724680, ST[1].v: 0, ST[2].v: 0 }
std/grid:stored { STR[@as(usize, @intCast(0))].v: 123, STR[@as(usize, @intCast(1))].v: 34, STR[@as(usize, @intCast(2))].v: 108, STR[@as(usize, @intCast(3))].v: 101, STR[@as(usize, @intCast(4))].v: 118, STR[@as(usize, @intCast(5))].v: 101, STR[@as(usize, @intCast(6))].v: 108, STR[@as(usize, @intCast(7))].v: 34, STR[@as(usize, @intCast(8))].v: 58, STR[@as(usize, @intCast(9))].v: 34 }
std/grid:stored { STR[@as(usize, @intCast(10))].v: 73, STR[@as(usize, @intCast(11))].v: 78, STR[@as(usize, @intCast(12))].v: 70, STR[@as(usize, @intCast(13))].v: 79, STR[@as(usize, @intCast(14))].v: 34, STR[@as(usize, @intCast(15))].v: 44, STR[@as(usize, @intCast(16))].v: 34, STR[@as(usize, @intCast(17))].v: 115, STR[@as(usize, @intCast(18))].v: 101, STR[@as(usize, @intCast(19))].v: 114 }
std/grid:stored { STR[@as(usize, @intCast(20))].v: 118, STR[@as(usize, @intCast(21))].v: 105, STR[@as(usize, @intCast(22))].v: 99, STR[@as(usize, @intCast(23))].v: 101, STR[@as(usize, @intCast(24))].v: 34, STR[@as(usize, @intCast(25))].v: 58, STR[@as(usize, @intCast(26))].v: 34, STR[@as(usize, @intCast(27))].v: 115, STR[@as(usize, @intCast(28))].v: 116, STR[@as(usize, @intCast(29))].v: 111 }
std/grid:stored { STR[@as(usize, @intCast(30))].v: 114, STR[@as(usize, @intCast(31))].v: 97, STR[@as(usize, @intCast(32))].v: 103, STR[@as(usize, @intCast(33))].v: 101, STR[@as(usize, @intCast(34))].v: 45, STR[@as(usize, @intCast(35))].v: 110, STR[@as(usize, @intCast(36))].v: 111, STR[@as(usize, @intCast(37))].v: 100, STR[@as(usize, @intCast(38))].v: 101, STR[@as(usize, @intCast(39))].v: 34 }
std/grid:stored { STR[@as(usize, @intCast(40))].v: 44, STR[@as(usize, @intCast(41))].v: 34, STR[@as(usize, @intCast(42))].v: 109, STR[@as(usize, @intCast(43))].v: 115, STR[@as(usize, @intCast(44))].v: 103, STR[@as(usize, @intCast(45))].v: 34, STR[@as(usize, @intCast(46))].v: 58, STR[@as(usize, @intCast(47))].v: 34, STR[@as(usize, @intCast(48))].v: 99, STR[@as(usize, @intCast(49))].v: 111 }
std/grid:stored { STR[@as(usize, @intCast(50))].v: 109, STR[@as(usize, @intCast(51))].v: 112, STR[@as(usize, @intCast(52))].v: 97, STR[@as(usize, @intCast(53))].v: 99, STR[@as(usize, @intCast(54))].v: 116, STR[@as(usize, @intCast(55))].v: 105, STR[@as(usize, @intCast(56))].v: 111, STR[@as(usize, @intCast(57))].v: 110, STR[@as(usize, @intCast(58))].v: 95, STR[@as(usize, @intCast(59))].v: 111 }
std/grid:stored { STR[@as(usize, @intCast(60))].v: 107, STR[@as(usize, @intCast(61))].v: 34, STR[@as(usize, @intCast(62))].v: 44, STR[@as(usize, @intCast(63))].v: 34, STR[@as(usize, @intCast(64))].v: 109, STR[@as(usize, @intCast(65))].v: 115, STR[@as(usize, @intCast(66))].v: 34, STR[@as(usize, @intCast(67))].v: 58, STR[@as(usize, @intCast(68))].v: 123, STR[@as(usize, @intCast(69))].v: 34 }
std/grid:stored { STR[@as(usize, @intCast(70))].v: 108, STR[@as(usize, @intCast(71))].v: 101, STR[@as(usize, @intCast(72))].v: 118, STR[@as(usize, @intCast(73))].v: 101, STR[@as(usize, @intCast(74))].v: 108, STR[@as(usize, @intCast(75))].v: 34, STR[@as(usize, @intCast(76))].v: 58, STR[@as(usize, @intCast(77))].v: 34, STR[@as(usize, @intCast(78))].v: 87, STR[@as(usize, @intCast(79))].v: 65 }
std/grid:stored { STR[@as(usize, @intCast(80))].v: 82, STR[@as(usize, @intCast(81))].v: 78, STR[@as(usize, @intCast(82))].v: 34, STR[@as(usize, @intCast(83))].v: 44, STR[@as(usize, @intCast(84))].v: 34, STR[@as(usize, @intCast(85))].v: 115, STR[@as(usize, @intCast(86))].v: 101, STR[@as(usize, @intCast(87))].v: 114, STR[@as(usize, @intCast(88))].v: 118, STR[@as(usize, @intCast(89))].v: 105 }
std/grid:stored { STR[@as(usize, @intCast(90))].v: 99, STR[@as(usize, @intCast(91))].v: 101, STR[@as(usize, @intCast(92))].v: 34, STR[@as(usize, @intCast(93))].v: 58, STR[@as(usize, @intCast(94))].v: 34, STR[@as(usize, @intCast(95))].v: 114, STR[@as(usize, @intCast(96))].v: 112, STR[@as(usize, @intCast(97))].v: 99, STR[@as(usize, @intCast(98))].v: 45, STR[@as(usize, @intCast(99))].v: 103 }
std/grid:stored { STR[@as(usize, @intCast(100))].v: 97, STR[@as(usize, @intCast(101))].v: 116, STR[@as(usize, @intCast(102))].v: 101, STR[@as(usize, @intCast(103))].v: 119, STR[@as(usize, @intCast(104))].v: 97, STR[@as(usize, @intCast(105))].v: 121, STR[@as(usize, @intCast(106))].v: 34, STR[@as(usize, @intCast(107))].v: 44, STR[@as(usize, @intCast(108))].v: 34, STR[@as(usize, @intCast(109))].v: 109 }
std/grid:stored { STR[@as(usize, @intCast(110))].v: 115, STR[@as(usize, @intCast(111))].v: 103, STR[@as(usize, @intCast(112))].v: 34, STR[@as(usize, @intCast(113))].v: 58, STR[@as(usize, @intCast(114))].v: 34, STR[@as(usize, @intCast(115))].v: 114, STR[@as(usize, @intCast(116))].v: 101, STR[@as(usize, @intCast(117))].v: 116, STR[@as(usize, @intCast(118))].v: 114, STR[@as(usize, @intCast(119))].v: 121 }
std/grid:stored { STR[@as(usize, @intCast(120))].v: 95, STR[@as(usize, @intCast(121))].v: 98, STR[@as(usize, @intCast(122))].v: 97, STR[@as(usize, @intCast(123))].v: 99, STR[@as(usize, @intCast(124))].v: 107, STR[@as(usize, @intCast(125))].v: 111, STR[@as(usize, @intCast(126))].v: 102, STR[@as(usize, @intCast(127))].v: 102, STR[@as(usize, @intCast(128))].v: 34, STR[@as(usize, @intCast(129))].v: 44 }
std/grid:stored { STR[@as(usize, @intCast(130))].v: 34, STR[@as(usize, @intCast(131))].v: 109, STR[@as(usize, @intCast(132))].v: 115, STR[@as(usize, @intCast(133))].v: 34, STR[@as(usize, @intCast(134))].v: 58, STR[@as(usize, @intCast(135))].v: 83, STR[@as(usize, @intCast(136))].v: 69, STR[@as(usize, @intCast(137))].v: 76, STR[@as(usize, @intCast(138))].v: 69, STR[@as(usize, @intCast(139))].v: 67 }
std/grid:stored { STR[@as(usize, @intCast(140))].v: 84, STR[@as(usize, @intCast(141))].v: 32, STR[@as(usize, @intCast(142))].v: 114, STR[@as(usize, @intCast(143))].v: 101, STR[@as(usize, @intCast(144))].v: 103, STR[@as(usize, @intCast(145))].v: 105, STR[@as(usize, @intCast(146))].v: 111, STR[@as(usize, @intCast(147))].v: 110, STR[@as(usize, @intCast(148))].v: 44, STR[@as(usize, @intCast(149))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(150))].v: 99, STR[@as(usize, @intCast(151))].v: 97, STR[@as(usize, @intCast(152))].v: 116, STR[@as(usize, @intCast(153))].v: 101, STR[@as(usize, @intCast(154))].v: 103, STR[@as(usize, @intCast(155))].v: 111, STR[@as(usize, @intCast(156))].v: 114, STR[@as(usize, @intCast(157))].v: 121, STR[@as(usize, @intCast(158))].v: 44, STR[@as(usize, @intCast(159))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(160))].v: 83, STR[@as(usize, @intCast(161))].v: 85, STR[@as(usize, @intCast(162))].v: 77, STR[@as(usize, @intCast(163))].v: 40, STR[@as(usize, @intCast(164))].v: 97, STR[@as(usize, @intCast(165))].v: 109, STR[@as(usize, @intCast(166))].v: 111, STR[@as(usize, @intCast(167))].v: 117, STR[@as(usize, @intCast(168))].v: 110, STR[@as(usize, @intCast(169))].v: 116 }
std/grid:stored { STR[@as(usize, @intCast(170))].v: 41, STR[@as(usize, @intCast(171))].v: 32, STR[@as(usize, @intCast(172))].v: 70, STR[@as(usize, @intCast(173))].v: 82, STR[@as(usize, @intCast(174))].v: 79, STR[@as(usize, @intCast(175))].v: 77, STR[@as(usize, @intCast(176))].v: 32, STR[@as(usize, @intCast(177))].v: 111, STR[@as(usize, @intCast(178))].v: 114, STR[@as(usize, @intCast(179))].v: 100 }
std/grid:stored { STR[@as(usize, @intCast(180))].v: 101, STR[@as(usize, @intCast(181))].v: 114, STR[@as(usize, @intCast(182))].v: 115, STR[@as(usize, @intCast(183))].v: 32, STR[@as(usize, @intCast(184))].v: 87, STR[@as(usize, @intCast(185))].v: 72, STR[@as(usize, @intCast(186))].v: 69, STR[@as(usize, @intCast(187))].v: 82, STR[@as(usize, @intCast(188))].v: 69, STR[@as(usize, @intCast(189))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(190))].v: 115, STR[@as(usize, @intCast(191))].v: 116, STR[@as(usize, @intCast(192))].v: 97, STR[@as(usize, @intCast(193))].v: 116, STR[@as(usize, @intCast(194))].v: 117, STR[@as(usize, @intCast(195))].v: 115, STR[@as(usize, @intCast(196))].v: 32, STR[@as(usize, @intCast(197))].v: 61, STR[@as(usize, @intCast(198))].v: 32, STR[@as(usize, @intCast(199))].v: 49 }
std/grid:stored { STR[@as(usize, @intCast(200))].v: 59, STR[@as(usize, @intCast(201))].v: 32, STR[@as(usize, @intCast(202))].v: 65, STR[@as(usize, @intCast(203))].v: 65, STR[@as(usize, @intCast(204))].v: 65, STR[@as(usize, @intCast(205))].v: 65, STR[@as(usize, @intCast(206))].v: 65, STR[@as(usize, @intCast(207))].v: 65, STR[@as(usize, @intCast(208))].v: 65, STR[@as(usize, @intCast(209))].v: 65 }
std/grid:stored { STR[@as(usize, @intCast(210))].v: 65, STR[@as(usize, @intCast(211))].v: 65, STR[@as(usize, @intCast(212))].v: 65, STR[@as(usize, @intCast(213))].v: 65, STR[@as(usize, @intCast(214))].v: 65, STR[@as(usize, @intCast(215))].v: 65, STR[@as(usize, @intCast(216))].v: 65, STR[@as(usize, @intCast(217))].v: 65, STR[@as(usize, @intCast(218))].v: 65, STR[@as(usize, @intCast(219))].v: 65 }
std/grid:stored { STR[@as(usize, @intCast(220))].v: 65, STR[@as(usize, @intCast(221))].v: 65, STR[@as(usize, @intCast(222))].v: 65, STR[@as(usize, @intCast(223))].v: 65, STR[@as(usize, @intCast(224))].v: 65, STR[@as(usize, @intCast(225))].v: 65, STR[@as(usize, @intCast(226))].v: 65, STR[@as(usize, @intCast(227))].v: 65, STR[@as(usize, @intCast(228))].v: 65, STR[@as(usize, @intCast(229))].v: 65 }
std/grid:stored { STR[@as(usize, @intCast(230))].v: 65, STR[@as(usize, @intCast(231))].v: 65, STR[@as(usize, @intCast(232))].v: 65, STR[@as(usize, @intCast(233))].v: 65, STR[@as(usize, @intCast(234))].v: 66, STR[@as(usize, @intCast(235))].v: 66, STR[@as(usize, @intCast(236))].v: 66, STR[@as(usize, @intCast(237))].v: 66, STR[@as(usize, @intCast(238))].v: 66, STR[@as(usize, @intCast(239))].v: 66 }
std/grid:stored { STR[@as(usize, @intCast(240))].v: 66, STR[@as(usize, @intCast(241))].v: 66, STR[@as(usize, @intCast(242))].v: 66, STR[@as(usize, @intCast(243))].v: 66, STR[@as(usize, @intCast(244))].v: 66, STR[@as(usize, @intCast(245))].v: 66, STR[@as(usize, @intCast(246))].v: 66, STR[@as(usize, @intCast(247))].v: 66, STR[@as(usize, @intCast(248))].v: 66, STR[@as(usize, @intCast(249))].v: 66 }
std/grid:stored { STR[@as(usize, @intCast(250))].v: 66, STR[@as(usize, @intCast(251))].v: 66, STR[@as(usize, @intCast(252))].v: 66, STR[@as(usize, @intCast(253))].v: 66, STR[@as(usize, @intCast(254))].v: 66, STR[@as(usize, @intCast(255))].v: 66, STR[@as(usize, @intCast(256))].v: 66, STR[@as(usize, @intCast(257))].v: 66, STR[@as(usize, @intCast(258))].v: 66, STR[@as(usize, @intCast(259))].v: 66 }
std/grid:stored { STR[@as(usize, @intCast(260))].v: 66, STR[@as(usize, @intCast(261))].v: 66, STR[@as(usize, @intCast(262))].v: 66, STR[@as(usize, @intCast(263))].v: 66, STR[@as(usize, @intCast(264))].v: 66, STR[@as(usize, @intCast(265))].v: 66, STR[@as(usize, @intCast(266))].v: 71, STR[@as(usize, @intCast(267))].v: 69, STR[@as(usize, @intCast(268))].v: 84, STR[@as(usize, @intCast(269))].v: 32 }
std/grid:stored { STR[@as(usize, @intCast(270))].v: 47, STR[@as(usize, @intCast(271))].v: 97, STR[@as(usize, @intCast(272))].v: 112, STR[@as(usize, @intCast(273))].v: 105, STR[@as(usize, @intCast(274))].v: 47, STR[@as(usize, @intCast(275))].v: 118, STR[@as(usize, @intCast(276))].v: 49, STR[@as(usize, @intCast(277))].v: 47, STR[@as(usize, @intCast(278))].v: 117, STR[@as(usize, @intCast(279))].v: 115 }
std/grid:stored { STR[@as(usize, @intCast(280))].v: 101, STR[@as(usize, @intCast(281))].v: 114, STR[@as(usize, @intCast(282))].v: 115, STR[@as(usize, @intCast(283))].v: 47, STR[@as(usize, @intCast(284))].v: 112, STR[@as(usize, @intCast(285))].v: 114, STR[@as(usize, @intCast(286))].v: 111, STR[@as(usize, @intCast(287))].v: 102, STR[@as(usize, @intCast(288))].v: 105, STR[@as(usize, @intCast(289))].v: 108 }
std/grid:stored { STR[@as(usize, @intCast(290))].v: 101, STR[@as(usize, @intCast(291))].v: 32, STR[@as(usize, @intCast(292))].v: 72, STR[@as(usize, @intCast(293))].v: 84, STR[@as(usize, @intCast(294))].v: 84, STR[@as(usize, @intCast(295))].v: 80, STR[@as(usize, @intCast(296))].v: 47, STR[@as(usize, @intCast(297))].v: 49, STR[@as(usize, @intCast(298))].v: 46, STR[@as(usize, @intCast(299))].v: 49 }
std/grid:stored { STR[@as(usize, @intCast(300))].v: 13, STR[@as(usize, @intCast(301))].v: 10, STR[@as(usize, @intCast(302))].v: 72, STR[@as(usize, @intCast(303))].v: 111, STR[@as(usize, @intCast(304))].v: 115, STR[@as(usize, @intCast(305))].v: 116, STR[@as(usize, @intCast(306))].v: 58, STR[@as(usize, @intCast(307))].v: 32, STR[@as(usize, @intCast(308))].v: 97, STR[@as(usize, @intCast(309))].v: 112 }
std/grid:stored { STR[@as(usize, @intCast(310))].v: 105, STR[@as(usize, @intCast(311))].v: 46, STR[@as(usize, @intCast(312))].v: 120, STR[@as(usize, @intCast(313))].v: 117, STR[@as(usize, @intCast(314))].v: 108, STR[@as(usize, @intCast(315))].v: 97, STR[@as(usize, @intCast(316))].v: 110, STR[@as(usize, @intCast(317))].v: 103, STR[@as(usize, @intCast(318))].v: 46, STR[@as(usize, @intCast(319))].v: 111 }
std/grid:stored { STR[@as(usize, @intCast(320))].v: 114, STR[@as(usize, @intCast(321))].v: 103, STR[@as(usize, @intCast(322))].v: 13, STR[@as(usize, @intCast(323))].v: 10, STR[@as(usize, @intCast(324))].v: 13, STR[@as(usize, @intCast(325))].v: 10, STR[@as(usize, @intCast(326))].v: 48, STR[@as(usize, @intCast(327))].v: 49, STR[@as(usize, @intCast(328))].v: 50, STR[@as(usize, @intCast(329))].v: 51 }
std/grid:stored { STR[@as(usize, @intCast(330))].v: 52, STR[@as(usize, @intCast(331))].v: 53, STR[@as(usize, @intCast(332))].v: 54, STR[@as(usize, @intCast(333))].v: 55, STR[@as(usize, @intCast(334))].v: 56, STR[@as(usize, @intCast(335))].v: 57, STR[@as(usize, @intCast(336))].v: 97, STR[@as(usize, @intCast(337))].v: 98, STR[@as(usize, @intCast(338))].v: 99, STR[@as(usize, @intCast(339))].v: 100 }
std/grid:stored { STR[@as(usize, @intCast(340))].v: 101, STR[@as(usize, @intCast(341))].v: 102, STR[@as(usize, @intCast(342))].v: 48, STR[@as(usize, @intCast(343))].v: 49, STR[@as(usize, @intCast(344))].v: 50, STR[@as(usize, @intCast(345))].v: 51, STR[@as(usize, @intCast(346))].v: 52, STR[@as(usize, @intCast(347))].v: 53, STR[@as(usize, @intCast(348))].v: 54, STR[@as(usize, @intCast(349))].v: 55 }
std/grid:stored { STR[@as(usize, @intCast(350))].v: 56, STR[@as(usize, @intCast(351))].v: 57, STR[@as(usize, @intCast(352))].v: 97, STR[@as(usize, @intCast(353))].v: 98, STR[@as(usize, @intCast(354))].v: 99, STR[@as(usize, @intCast(355))].v: 100, STR[@as(usize, @intCast(356))].v: 101, STR[@as(usize, @intCast(357))].v: 102, STR[@as(usize, @intCast(358))].v: 48, STR[@as(usize, @intCast(359))].v: 49 }
std/grid:stored { STR[@as(usize, @intCast(360))].v: 50, STR[@as(usize, @intCast(361))].v: 51, STR[@as(usize, @intCast(362))].v: 52, STR[@as(usize, @intCast(363))].v: 53, STR[@as(usize, @intCast(364))].v: 54, STR[@as(usize, @intCast(365))].v: 55, STR[@as(usize, @intCast(366))].v: 56, STR[@as(usize, @intCast(367))].v: 57, STR[@as(usize, @intCast(368))].v: 97, STR[@as(usize, @intCast(369))].v: 98 }
std/grid:stored { STR[@as(usize, @intCast(370))].v: 99, STR[@as(usize, @intCast(371))].v: 100, STR[@as(usize, @intCast(372))].v: 101, STR[@as(usize, @intCast(373))].v: 102, STR[@as(usize, @intCast(374))].v: 48, STR[@as(usize, @intCast(375))].v: 49, STR[@as(usize, @intCast(376))].v: 50, STR[@as(usize, @intCast(377))].v: 51, STR[@as(usize, @intCast(378))].v: 52, STR[@as(usize, @intCast(379))].v: 53 }
std/grid:stored { STR[@as(usize, @intCast(380))].v: 54, STR[@as(usize, @intCast(381))].v: 55, STR[@as(usize, @intCast(382))].v: 56, STR[@as(usize, @intCast(383))].v: 57, STR[@as(usize, @intCast(384))].v: 97, STR[@as(usize, @intCast(385))].v: 98, STR[@as(usize, @intCast(386))].v: 99, STR[@as(usize, @intCast(387))].v: 100, STR[@as(usize, @intCast(388))].v: 101, STR[@as(usize, @intCast(389))].v: 102 }

std/grid:stored { PO[0].v: 0, PO[1].v: 68, PO[2].v: 135, PO[3].v: 202, PO[4].v: 266, PO[5].v: 326 }
std/grid:stored { PL[0].v: 68, PL[1].v: 67, PL[2].v: 67, PL[3].v: 64, PL[4].v: 60, PL[5].v: 64 }

pub tor lcg { d: i64 } -> i64
lcg = idv(v: (ST[0].v * 1103515245 + 12345) & 2147483647): r
    |> std/grid:stored { ST[0].v: r }
    |> ret0(): _ -> 0

// pushb{byte}: BLK[blk_base + ST[2]] = byte; ST[2]++  — blk_base = ST[1]*32768
pub tor pushb { byte: i64 } -> i64
pushb = idv(v: ST[1].v * 32768 + ST[2].v): pos
    |> std/grid:stored { BLK[@as(usize, @intCast(pos))].v: byte, ST[2].v: ST[2].v + 1 }
    |> ret0(): _ -> 0

// phrase copy: append_phrase(k) — k selects phrase; phrases 0,1 have trailing structure
pub tor phrase { k: i64 } -> i64
phrase = if(k == 0)
| then
    |> phcopy(p: 0, j: 0): _
    |> ret0(): _ -> 0
| else
    |> phr2(k): _
    |> ret0(): _ -> 0

pub tor phr2 { k: i64 } -> i64
phr2 = if(k == 1)
| then
    |> phcopy(p: 1, j: 0): _
    |> ret0(): _ -> 0
| else
    |> phr3(k): _
    |> ret0(): _ -> 0

pub tor phr3 { k: i64 } -> i64
phr3 = if(k == 2)
| then
    |> phcopy(p: 2, j: 0): _
    |> ret0(): _ -> 0
| else
    |> phr4(k): _
    |> ret0(): _ -> 0

pub tor phr4 { k: i64 } -> i64
phr4 = if(k == 3)
| then
    |> phcopy(p: 3, j: 0): _
    |> ret0(): _ -> 0
| else
    |> phr5(k): _
    |> ret0(): _ -> 0

pub tor phr5 { k: i64 } -> i64
phr5 = if(k == 4)
| then
    |> phcopy(p: 4, j: 0): _
    |> ret0(): _ -> 0
| else
    |> phcopy(p: 5, j: 0): _
    |> ret0(): _ -> 0

// phcopy{p}: copy STR[PO[p]..+PL[p]) -> BLK
pub tor phcopy { p: i64, j: i64 } -> i64
phcopy = if(j >= PL[@as(usize, @intCast(p))].v)
| then -> 0
| else
    |> idv(v: STR[@as(usize, @intCast(PO[@as(usize, @intCast(p))].v + j))].v): ch
    |> pushb(byte: ch): _
    |> phcopy(p, j: j + 1): r -> r

// ---- block generator: fill BLK[blk_base..+32768) via ST[2] pos ----
pub tor gen { d: i64 } -> i64
gen = if(ST[2].v >= 32768)
| then -> 0
| else
    |> lcg(d: 0): _
    |> idv(v: @rem(ST[0].v, 10)): k
    |> idv(v: ST[2].v): _
    |> gdisp(k): _
    |> gen(d): r -> r

pub tor gdisp { k: i64 } -> i64
gdisp = if(k < 6)
| then
    |> gphrase(k): _
    |> ret0(): _ -> 0
| else
    |> gdisp2(k): _
    |> ret0(): _ -> 0

pub tor gdisp2 { k: i64 } -> i64
gdisp2 = if(k < 8)
| then
    |> grun(k): _
    |> ret0(): _ -> 0
| else
    |> grand(k): _
    |> ret0(): _ -> 0

// k<6: append_phrase(k) + 3 digits + \n  — phrase then lcg v%1000 digits
pub tor gphrase { k: i64 } -> i64
gphrase = phrase(k): _
    |> lcg(d: 0): _
    |> idv(v: @rem(ST[0].v, 1000)): v
    |> idv(v: @divTrunc(v, 100)): d1
    |> pushb(byte: 48 + d1): _
    |> idv(v: @divTrunc(@rem(v, 100), 10)): d2
    |> pushb(byte: 48 + d2): _
    |> idv(v: 48 + @rem(v, 10)): d3
    |> pushb(byte: d3): _
    |> pushb(byte: 10): _
    |> ret0(): _ -> 0

// k<8 (6,7): run-length — lcg ch=65+rng%26, rl=12+rng%48, push ch rl times
pub tor grun { k: i64 } -> i64
grun = lcg(d: 0): _
    |> idv(v: 65 + @rem(ST[0].v, 26)): ch
    |> std/grid:stored { ST[3].v: ch }
    |> lcg(d: 0): _
    |> idv(v: 12 + @rem(ST[0].v, 48)): rl
    |> std/grid:stored { ST[4].v: rl }
    |> runp(j: 0): _
    |> ret0(): _ -> 0

pub tor runp { j: i64 } -> i64
runp = if(j >= ST[4].v)
| then -> 0
| else
    |> pushb(byte: ST[3].v): _
    |> runp(j: j + 1): r -> r

// else: rl=8+rng%24 random printable 32+rng%95
pub tor grand { k: i64 } -> i64
grand = lcg(d: 0): _
    |> idv(v: 8 + @rem(ST[0].v, 24)): rl
    |> std/grid:stored { ST[4].v: rl }
    |> randp(j: 0): _
    |> ret0(): _ -> 0

pub tor randp { j: i64 } -> i64
randp = if(j >= ST[4].v)
| then -> 0
| else
    |> lcg(d: 0): _
    |> idv(v: 32 + @rem(ST[0].v, 95)): ch
    |> pushb(byte: ch): _
    |> randp(j: j + 1): r -> r

// ---- LZ4 block compressor ----
// state: ST[7]=ip ST[8]=anchor ST[9]=op; CMP[op] output; HT hash->last ip
// creset{i}: ht[i]=-1 for i<4096
pub tor creset { i: i64 } -> i64
creset = if(i >= 4096)
| then -> 0
| else
    |> std/grid:stored { HT[@as(usize, @intCast(i))].v: -1 }
    |> creset(i: i + 1): r -> r

// seq4{ip}: read 4 bytes at base+ip -> ST[10]
pub tor cscan { ip: i64, base: i64, n: i64 } -> i64
cscan = if(ip >= n - 12)
| then
    // last literals
    |> idv(v: n - ST[8].v): ll
    |> lastlit(ll, base): _
    |> ret0(): _ -> 0
| else
    |> idv(v: base + ip): p
    |> idv(v: BLK[@as(usize, @intCast(p))].v): b0
    |> idv(v: BLK[@as(usize, @intCast(p + 1))].v): b1
    |> idv(v: BLK[@as(usize, @intCast(p + 2))].v): b2
    |> idv(v: BLK[@as(usize, @intCast(p + 3))].v): b3
    |> idv(v: b0 | (b1 * 256) | (b2 * 65536) | (b3 * 16777216)): seq
    |> idv(v: ((seq * 73244475) >> 18) & 4095): h
    |> idv(v: HT[@as(usize, @intCast(h))].v): ref
    |> std/grid:stored { HT[@as(usize, @intCast(h))].v: ip }
    |> ctry(ip, base, n, seq, ref, h): _
    |> ret0(): _ -> 0

pub tor ctry { ip: i64, base: i64, n: i64, seq: i64, ref: i64, h: i64 } -> i64
ctry = if(ref >= 0)
| then
    |> idv(v: ip - ref): d
    |> ifcd1(ip, base, n, seq, ref, d): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

pub tor ifcd1 { ip: i64, base: i64, n: i64, seq: i64, ref: i64, d: i64 } -> i64
ifcd1 = if(d <= 65535)
| then
    |> cmatch(ip, base, n, ref): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

// cmatch: verify 4 bytes then extend
pub tor cmatch { ip: i64, base: i64, n: i64, ref: i64 } -> i64
cmatch = idv(v: base + ref): rp
    |> idv(v: base + ip): pp
    |> idv(v: BLK[@as(usize, @intCast(rp))].v): rb0
    |> idv(v: BLK[@as(usize, @intCast(pp))].v): pb0
    |> ifcm1(ip, base, n, ref, rb0, pb0): _
    |> ret0(): _ -> 0

pub tor ifcm1 { ip: i64, base: i64, n: i64, ref: i64, rb0: i64, pb0: i64 } -> i64
ifcm1 = if(rb0 == pb0)
| then
    |> idv(v: BLK[@as(usize, @intCast(base + ref + 1))].v): rb1
    |> idv(v: BLK[@as(usize, @intCast(base + ip + 1))].v): pb1
    |> ifcm2(ip, base, n, ref, rb1, pb1): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

pub tor ifcm2 { ip: i64, base: i64, n: i64, ref: i64, rb1: i64, pb1: i64 } -> i64
ifcm2 = if(rb1 == pb1)
| then
    |> idv(v: BLK[@as(usize, @intCast(base + ref + 2))].v): rb2
    |> idv(v: BLK[@as(usize, @intCast(base + ip + 2))].v): pb2
    |> ifcm3(ip, base, n, ref, rb2, pb2): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

pub tor ifcm3 { ip: i64, base: i64, n: i64, ref: i64, rb2: i64, pb2: i64 } -> i64
ifcm3 = if(rb2 == pb2)
| then
    |> idv(v: BLK[@as(usize, @intCast(base + ref + 3))].v): rb3
    |> idv(v: BLK[@as(usize, @intCast(base + ip + 3))].v): pb3
    |> ifcm4(ip, base, n, ref, rb3, pb3): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

pub tor ifcm4 { ip: i64, base: i64, n: i64, ref: i64, rb3: i64, pb3: i64 } -> i64
ifcm4 = if(rb3 == pb3)
| then
    // extend match: mlen=4; while ip+mlen < n-5 && blk[rp+mlen]==blk[pp+mlen] mlen++
    |> extlen(ip, base, n, ref, mlen: 4): _
    |> ret0(): _ -> 0
| else
    |> cstep(ip, base, n): _
    |> ret0(): _ -> 0

pub tor extlen { ip: i64, base: i64, n: i64, ref: i64, mlen: i64 } -> i64
extlen = if(ip + mlen >= n - 5)
| then
    |> emitmatch(ip, base, n, ref, mlen): _
    |> ret0(): _ -> 0
| else
    |> idv(v: BLK[@as(usize, @intCast(base + ref + mlen))].v): a
    |> idv(v: BLK[@as(usize, @intCast(base + ip + mlen))].v): b
    |> ifex1(ip, base, n, ref, mlen, a, b): _
    |> ret0(): _ -> 0

pub tor ifex1 { ip: i64, base: i64, n: i64, ref: i64, mlen: i64, a: i64, b: i64 } -> i64
ifex1 = if(a == b)
| then
    |> extlen(ip, base, n, ref, mlen: mlen + 1): _
    |> ret0(): _ -> 0
| else
    |> emitmatch(ip, base, n, ref, mlen): _
    |> ret0(): _ -> 0

// emitmatch{ip,base,n,ref,mlen}: emit token+literals+offset+ext, advance ip/anchor, continue scan
pub tor emitmatch { ip: i64, base: i64, n: i64, ref: i64, mlen: i64 } -> i64
emitmatch = idv(v: ip - ST[8].v): lit_len
    |> idv(v: mlen - 4): m_extra
    |> idv(v: lit_len): t1
    |> iftl(x: t1): tok_lit
    |> idv(v: m_extra): t2
    |> iftm(x: t2): tok_m
    |> idv(v: (tok_lit * 16) | tok_m): tok
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: tok, ST[9].v: ST[9].v + 1 }
    |> litext(lit_len, base, j: 0): _
    |> litcopy(lit_len, base, j: 0): _
    |> offemit(ip, ref): _
    |> mext(m_extra): _
    |> advmatch(ip, base, n, mlen): _
    |> ret0(): _ -> 0

pub tor iftl { x: i64 } -> i64
iftl = if(x >= 15)
| then -> 15
| else -> x

pub tor iftm { x: i64 } -> i64
iftm = if(x >= 15)
| then -> 15
| else -> x

// litext{lit_len,base}: if lit_len>=15 emit 255-ext bytes + rem
pub tor litext { lit_len: i64, base: i64, j: i64 } -> i64
litext = if(lit_len < 15)
| then -> 0
| else
    |> idv(v: lit_len - 15): rem
    |> extbytes(rem): _
    |> ret0(): _ -> 0

pub tor extbytes { rem: i64 } -> i64
extbytes = if(rem >= 255)
| then
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: 255, ST[9].v: ST[9].v + 1 }
    |> extbytes(rem: rem - 255): _
    |> ret0(): _ -> 0
| else
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: rem, ST[9].v: ST[9].v + 1 }
    |> ret0(): _ -> 0

// litcopy{lit_len,base}: copy BLK[base+anchor+j] -> CMP[op++]
pub tor litcopy { lit_len: i64, base: i64, j: i64 } -> i64
litcopy = if(j >= lit_len)
| then -> 0
| else
    |> idv(v: BLK[@as(usize, @intCast(base + ST[8].v + j))].v): ch
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: ch, ST[9].v: ST[9].v + 1 }
    |> litcopy(lit_len, base, j: j + 1): r -> r

// offemit{ip,ref}: off=ip-ref -> CMP[op]=off&255, CMP[op+1]=(off>>8)&255
pub tor offemit { ip: i64, ref: i64 } -> i64
offemit = idv(v: ip - ref): off
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: off & 255 }
    |> idv(v: ST[9].v + 1): p2
    |> std/grid:stored { CMP[@as(usize, @intCast(p2))].v: (off >> 8) & 255, ST[9].v: p2 + 1 }
    |> ret0(): _ -> 0

// mext{m_extra}: if >=15 emit 255-ext + rem
pub tor mext { m_extra: i64 } -> i64
mext = if(m_extra < 15)
| then -> 0
| else
    |> idv(v: m_extra - 15): rem
    |> extbytes(rem): _
    |> ret0(): _ -> 0

// advmatch: ip += mlen; anchor = ip; continue cscan WITHOUT ip+=1
pub tor advmatch { ip: i64, base: i64, n: i64, mlen: i64 } -> i64
advmatch = idv(v: ip + mlen): nip
    |> std/grid:stored { ST[7].v: nip, ST[8].v: nip }
    |> cscan(ip: nip, base, n): r -> r

// cstep: no match — ip += 1, continue
pub tor cstep { ip: i64, base: i64, n: i64 } -> i64
cstep = cscan(ip: ip + 1, base, n): r -> r

// lastlit{ll,base}: final literals — token tok_lit<<4 (no match nibble)
pub tor lastlit { ll: i64, base: i64 } -> i64
lastlit = idv(v: ll): t1
    |> iftl(x: t1): tok_lit
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: tok_lit * 16, ST[9].v: ST[9].v + 1 }
    |> litext(lit_len: ll, base, j: 0): _
    |> litcopy2(lit_len: ll, base, j: 0): _
    |> ret0(): _ -> 0

// litcopy2: same as litcopy but anchored at ST[8] (anchor unchanged)
pub tor litcopy2 { lit_len: i64, base: i64, j: i64 } -> i64
litcopy2 = if(j >= lit_len)
| then -> 0
| else
    |> idv(v: BLK[@as(usize, @intCast(base + ST[8].v + j))].v): ch
    |> std/grid:stored { CMP[@as(usize, @intCast(ST[9].v))].v: ch, ST[9].v: ST[9].v + 1 }
    |> litcopy2(lit_len, base, j: j + 1): r -> r

// ---- per-block hash over DECOMP == BLK bytes (lossless), seeded with clen ----
pub tor bhash { j: i64, base: i64, h: i64 } -> i64
bhash = if(j >= 32768)
| then -> h
| else
    |> idv(v: @rem(h * 131 + BLK[@as(usize, @intCast(base + j))].v, 1000000007)): nh
    |> bhash(j: j + 1, base, h: nh): r -> r

// ---- drivers ----
pub tor genblock { bi: i64 } -> i64
genblock = if(bi >= 24)
| then -> 0
| else
    |> std/grid:stored { ST[1].v: bi, ST[2].v: 0 }
    |> gen(d: 0): _
    |> genblock(bi: bi + 1): r -> r

// compressblock{bi}: creset, scan, store clen->ST[5], hash->HH[bi]
pub tor compressblock { bi: i64 } -> i64
compressblock = if(bi >= 24)
| then -> 0
| else
    |> creset(i: 0): _
    |> std/grid:stored { ST[7].v: 0, ST[8].v: 0, ST[9].v: 0 }
    |> cscan(ip: 0, base: bi * 32768, n: 32768): _
    |> idv(v: ST[9].v): clen
    |> std/grid:stored { ST[5].v: clen }
    |> bhash(j: 0, base: bi * 32768, h: clen): hh
    |> std/grid:stored { HH[@as(usize, @intCast(bi))].v: hh }
    |> idv(v: ST[10].v + clen): tc
    |> std/grid:stored { ST[10].v: tc }
    |> compressblock(bi: bi + 1): r -> r

// ck loop: 4 rounds x 24 blocks, ck=(ck*31+HH[bi])%mod — h identical each round
pub tor ckloop { r: i64, bi: i64 } -> i64
ckloop = if(r >= 4)
| then -> 0
| else
    |> ckbi(bi: 0): _
    |> ckloop(r: r + 1, bi): rr -> rr

pub tor ckbi { bi: i64 } -> i64
ckbi = if(bi >= 24)
| then -> 0
| else
    |> idv(v: @rem(ST[11].v * 31 + HH[@as(usize, @intCast(bi))].v, 1000000007)): nc
    |> std/grid:stored { ST[11].v: nc }
    |> ckbi(bi: bi + 1): r -> r

// main: generate 24 blocks, compress each once (deterministic -> identical across 4 rounds),
// hash decomp==src bytes seeded with clen, then ck loop + totals
genblock(bi: 0): _
|> compressblock(bi: 0): _
|> std/grid:stored { ST[11].v: 0 }
|> ckloop(r: 0, bi: 0): _
|> idv(v: ST[10].v * 4): tw
|> std/io:print.ln("{{ tw:d }}")
|> std/io:print.ln("{{ ST[11].v:d }}")
