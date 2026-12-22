Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FB3606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 07:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=iGIz2ie+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtnDl5WWgz3bTf;
	Tue, 22 Dec 2026 18:43:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c405::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797925415;
	cv=pass; b=brWDn4z4IiN8iYgfxCtnfDIrxvHp4MC5I4kiyakNjeHaybbWX5ks/rW1aHyamwrWf4Nv3IeJ8CO7pQtzywHr9AMYfduAicsWEhSC+3yQv9UKY3044ShgBhIIJsB7LB/tk39dt97IAloByUafegBavUzZN6QhxcDQRO5oNATTBP9fqYl1I2ObLRH0ovE/jBmS1vWOQKgoQZeOskdHch/brUnE08wwLOOKwh2ityC5OAvR/E0Xj+HRe6T4PvyQ4Z1ukWMNnqmhk/mgPfM7fB9yIBmSjsQCIsUMbohGkjGjR5zKrsTRkOop6kDJJG1kQrw/HtncVhH7eEYPbhG6qKcHIg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797925415; c=relaxed/relaxed;
	bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=HDgTeVrJ5EakW8Kt0Rs9DfH0qr1ZB9Tk2vLMtSamMbZ/5z6K8QjOPPc3N/tRhktr/OIXpydXBD3hnmJKCzozVIV3J8aYhhqCWqu+a5x+gOb8zdyg9xG9LCj5/HL4g4XbQU9yFTq3TIlVd0oE98h7Scrr7G2X1ph77x3FPblUOAzmGcFpmgUaTutIbQ/Tjns0pBW9zwPVdejHnwjQNIApxPv/xiL3iuRbZMMmQAkrpYnTxy33KoJMk0LsegDXzYiTLzAGMfmjoc4v0dM/4qWB1TVnS2KtM2Mo/I5EVpEFPRW3LUoxR68GSTQMd76rZlNTCdFqj+9U4ivcSDG6L+O99g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=nuvoton.com; dkim=pass (2048-bit key; unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=iGIz2ie+; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=jjliu0@nuvoton.com; receiver=lists.ozlabs.org) smtp.mailfrom=nuvoton.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=nuvoton.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nuvoton.com header.i=@nuvoton.com header.a=rsa-sha256 header.s=selector1 header.b=iGIz2ie+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nuvoton.com (client-ip=2a01:111:f403:c405::7; helo=tydpr03cu002.outbound.protection.outlook.com; envelope-from=jjliu0@nuvoton.com; receiver=lists.ozlabs.org)
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c405::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtnDj36gbz30Yb
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 18:43:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ECLsktWasY6j5QQnkspRFboofVIjNapNZdhdMcNFocK6yycTQv4TjiwTu/L052psCewVNZgEpemen3LqaO5p30D6QDqLV2wAp6mAqSLdrlPuzWBrC56Ai9dE+2ofMxYiEAWf8U2C2P5Mi+XG8wBRafB5SF7mf54PhOW80XGESraWkEuJCBXAVRlu0qFkjsC5MgMuWxivMQMrvoQcjT0MBlWa85MJDxrKimeOKUFjzArR3EDELfaAmD51p5bPhgIuv3DcBx7/YdIQ53Zfkwy/pC/HBvEUrhlEIc0iK35WL2BBbD6HE1NSPQQkEvB+grFNQLcEoET/pHzYHe3CoIXOgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
 b=e6FJfC9bC96/BmJz1QjF1vFMPCzbJCiG064xu0PlfcywNQPLnXI5/O3seCTHXmixQLcXCOPHVasdL5pwIvWZ3J0Ta2OiQOUHLiX1FehZ9knDBr9KtQ2XZioS1lvD0gea5LKncVvEourQoAoLJYolA75FbAAhlXQuDHX5CK85TlOnR71he+B/fgf23XGVsEleliql9wKwIz2QSOBfr8qePMrqD08sZ7/rl3XztiDQsqWnoa1wAw/2uVedL8abkqQJoIa9CGnNTbyhqHKlZGJAFVNgCt00dWYdHAmqsiPfhmfspBuNyWXODUUunOkI4tcoHkmy63HrdEWG8i2s1ud2WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nuvoton.com; dmarc=pass action=none header.from=nuvoton.com;
 dkim=pass header.d=nuvoton.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nuvoton.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+32k5fgRd2yLJIxENaQ897r21Daf353wKAHzjy2UsDo=;
 b=iGIz2ie+d/Z4cHT5VOAFlZj1VRuGhRcjLdB3ZRyHpYk8rtEAw47U4dDFmAvasuBxnuRy22lAjPl0YDoNt9Q8/cA9mk03yROHeX1C8gufTYLhEIlag87lR5r9g4pMtzS1MQoCWzk7up0Q+PTBhC1hpvohJ/PJFvbtVu1ovnSaIFsFoFtSrO87HIkGVZXu/mKlvT/P7OEvLaOe6/Fxx9uncSRwEfSFZrSCInMfwqUz5AYMRfiSjsDnim3PATPzzIIKoz0G7OCPGjgDE5AuHHc0HAq1FVwdkZFMjPq7v0qYWDDH+TQBR1L4TB6xZB36p6tMrCbIh5WCLX0xu198q4DQLQ==
Received: from SEYPR03MB7315.apcprd03.prod.outlook.com (2603:1096:101:122::12)
 by SEYPR03MB6903.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 07:43:14 +0000
Received: from SEYPR03MB7315.apcprd03.prod.outlook.com
 ([fe80::ead3:28a1:ea98:8ac0]) by SEYPR03MB7315.apcprd03.prod.outlook.com
 ([fe80::ead3:28a1:ea98:8ac0%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 07:43:14 +0000
From: "JJLIU0@nuvoton.com" <JJLIU0@nuvoton.com>
To: "William A. Kennington III" <william@wkennington.com>, "YSCHU@nuvoton.com"
	<YSCHU@nuvoton.com>
CC: Tomer Maimon <tmaimon77@gmail.com>, "u-boot@lists.denx.de"
	<u-boot@lists.denx.de>, "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
Subject: RE: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Thread-Topic: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?
Thread-Index: AQHdkSFTEGlYe/Dld0681c4PW+rVOLdoqrWg
Date: Tue, 22 Dec 2026 07:43:14 +0000
Message-ID:
 <SEYPR03MB73150BC3F3F293648C1B5E318258A@SEYPR03MB7315.apcprd03.prod.outlook.com>
References: <20261221080009.3505412-1-william@wkennington.com>
In-Reply-To: <20261221080009.3505412-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SEYPR03MB7315:EE_|SEYPR03MB6903:EE_
x-ms-publictraffictype: Email
client-request-id: 364b3c01-106b-4229-8ee2-1bb53f8b1fe5
request-id: 249f098a-0301-478a-cfbe-08df5fff3c93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 NfOumGXu9CJyXeIk8T8//s2CYOqyLhK6RGcStLmlkHZ0BHTfc6M9tN7xw6WgMo2S6T5J74uioejeHX2x4GuDnSO4aRPr3a3tuCNrfK9E1Bk/CmHCUPELx2R+yZcLBLWbVQti6jLxTpqOXXmlUeZXs8qrfAd60ORFwy96HclCyOx0EqjD5a7KvH/kZOMTZEOUJBM5Tyffvwxj81+VtF95cx0pkxyzRHPTl/ymvIkKrB56izVxIXS7gUrSKvRQzOIa1WfEAMg+nPPSwWJ3dGGp37IUXTGPa0awVS9EjBZjUtef9LoHfjPLq+FkQCSeYwEHQY7bBttksVyE+dFMhKlTQXZi0qXVg8bEsbYJ1NwUK0tqLV8tKLeaM5Cdpo5CAm0Nu6Ab+S6hnLPXzCH3EaX9LCdXCqqNA0bAxXcpczgAnDLTB6pO+YMjp0eKAUdywOX9e43YptcohNde5YPhl6PW3EkeeA2OZmpiK29yhr+WZ0YPFCG72OD3dhmNCLYi5RzOSj088V8QPcQLO+hGDGcHq5vNprmqU/qD2m2RToHOLkk6rBMorRLLwbc5Jdge5QKJMCtkAlHJXLPg+TGAtREHVPBVqPbMstxF0NZHeF1NvvHLxG6ZAQXfs2p76YBckThDYHwzcwXCWZoibcgokyj3OnO5c1/fWAEn3V59twEItyM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?Gkq/HsPEFyLLZJ3fpbnlZwIq9BJzLxBbEf0aoWFzXZrjnWcrBECOdufAy0dI?=
 =?us-ascii?Q?FP2o/7YZs+ZidZgI14G1+xSu3Tt0mk36UagHKNoMdFoyuk5Z/CxX+hojAihc?=
 =?us-ascii?Q?Nv3gXyPKLHMEY9fPeYBwfFoKr4AB51eXOFirBpUoHbc21d1dK0sQ1Br4Z8ZG?=
 =?us-ascii?Q?gCcW673X2JpQTzF9QQDEvaJ01BLV872SIDQH6Fa8e3LWtmmAUfR8FqnL4FzI?=
 =?us-ascii?Q?2obySB+d1QbGIOSiMU5ni2e8/0I+j7/p2frnD4bMkZ/h0KEVUo4wqGk56Z9T?=
 =?us-ascii?Q?+i99HVLTtKOaQPUID1jNfaLYBG/s5VW/qgZcO8kNT/WgiSLkJ1BNdeX3FkDf?=
 =?us-ascii?Q?GEoYB53H+YHJjmwfzbwTr5SxAWshCGTRWvjqL346P+8WY40ETCUtuOj1q037?=
 =?us-ascii?Q?jPdimxI+ojf4xJN6Y8ibxhxznoBGqyob61Ox7+OCduJlbaNmbtb0T4orJI6J?=
 =?us-ascii?Q?5wmCWl/OGUhDG55tBtpj4qBxin5VAix5IAr01zFEssZgtfVYl2O/1giPC6x1?=
 =?us-ascii?Q?AATdNXI33Yr9r3MHv2FiLur11hC9zt0L7mDzHl/ojAL7W6MzsAokzRNCv1Yr?=
 =?us-ascii?Q?bAh3koW2NjXas/GAef/YRf72kKPeHf4WFhcISf7vtn1Y1qYVU2skJaGuvmBN?=
 =?us-ascii?Q?1F8XEVcGAAnGEPco7FOhcLqIBNctgATlbwrqaiXevmTd/4uibBZEeNiNVAxH?=
 =?us-ascii?Q?rjD6gCihPqIgDarAArsS1sCTZCQeLs/sJIuINcK4o6JrPSONxRmBaLKFKy3z?=
 =?us-ascii?Q?EmST1ScAue4FydH0sfD83f/ka4+o4TtEX7GPbbwoQN/w0xoOos/Tx0LxnsrO?=
 =?us-ascii?Q?6vX81prIKlJ1cZ8xX1lCGm0G24IGr/WZjxejB3LSLJibX0UlhsI+rl+osvXQ?=
 =?us-ascii?Q?Ndv6LPmX8p4kaEe8tKZ8HjVxMBL5WBzD9owWDWH7b2qzkgJ5wgSUjIja88Up?=
 =?us-ascii?Q?ReNVOxbHx6Ll98tjFrDSBqT7Cu6Hhe2dZVL+P9M3DGhJ0+qMhlztrEpLU+yI?=
 =?us-ascii?Q?6o0B3Va93jwUtnn6n+/LtqIQ3TBqyM1IbJBthcHNMCpM7fTOOWaFjpCRuDxm?=
 =?us-ascii?Q?5EZaIDa+T0HJVfeO7QdqN7y0b0abOGLRG4Hopnj5mRfv2pzC5Kz4SFdMgc8l?=
 =?us-ascii?Q?Fe+dobLSS8N98PevNkYJDOqaJ2Bpz7JMc1zrg+w3Ci3nRmdCkF8L7awseSIa?=
 =?us-ascii?Q?aN664zV4uOxu6KCArAR9iiwTpBVRrSz59neL/fY7fsWhII3ukGPF8gvAvFr/?=
 =?us-ascii?Q?nE5l+LRLX59Xz3PNYZ3LWefkfn45jKfyWGK/Fw0mUg2FzOU4D3TRHhr8o2Ln?=
 =?us-ascii?Q?+01co6hAsxQ8hSPyYF0676qa7/+kxz5euRkjoI4tHRJOq/umUDQwG7UI8y2J?=
 =?us-ascii?Q?JxzubNT27tdpa0cE3DF/sDhD/gymTGE4OYnT63A62L4RPnec/r/FrISGKIku?=
 =?us-ascii?Q?kFGPc9eCeETylCA3beW8uw0lzBwXLQeXvpos29sbUD2pabtIpaF80y61jOwF?=
 =?us-ascii?Q?EbPZK+1iZVo8UsIXNsJqx9UzmZZlFbb7KFYYeMtC1ca1enHGhyFX+RLbzJC8?=
 =?us-ascii?Q?Z4vWeSAEQOO1aH1OGsgWkiMtrJ+1EK1bcBXpqaPwFVtYdEK56iozHcW8V+fi?=
 =?us-ascii?Q?r5RJqQRzkZvnGap4hTRLuTXmOW40gWa4jVRzIEMZto2bahAM9hlzMc7kX2nu?=
 =?us-ascii?Q?Z0dr4Sd5kw7bx/+XF0G55lvo3eLmyZ1c7Zxb0gd/fj0Xi/lM?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nuvoton.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR03MB7315.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 249f098a-0301-478a-cfbe-08df5fff3c93
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 07:43:14.7300
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a3f24931-d403-4b4a-94f1-7d83ac638e07
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vII1UekK9ilmzPRegwLD26ePgTQoQ/rtIWo29iwnob63jGPJ07KJs/5UaVj7byiGMk++5Coo9sujkRct6A+I0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR03MB6903
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

Thanks for reaching out.

I have sent the three commits to the U-Boot list, rebased onto main,
with Stanley's authorship and Signed-off-by kept:

  [PATCH v1 0/3] npcm8xx: Fix SGMII link issues and add A3 chip ID

"Soft reset SGMII PHY" needed a context update because dw_phy_init()
has changed upstream, but the code change itself is the same. Reviews
and Tested-by tags from your NPCM8xx platforms would be very welcome.

For the GFX workaround, we agree that DT is the better fit. Please go
ahead and send a patch to the U-Boot list, and Cc Stanley and me so
we can review it.

Best regards,
Jim





-----Original Message-----
From: William A. Kennington III <william@wkennington.com>
Sent: Monday, December 21, 2026 4:00 PM
To: CS20 YSChu <YSCHU@nuvoton.com>; CS20 JJLiu0 <JJLIU0@nuvoton.com>
Cc: William A. Kennington III <william@wkennington.com>; Tomer Maimon <tmai=
mon77@gmail.com>; u-boot@lists.denx.de; openbmc@lists.ozlabs.org
Subject: Plans to upstream NPCM8xx patches from Nuvoton-Israel/u-boot?

CAUTION - External Email: Do not click links or open attachments unless you=
 acknowledge the sender and content.


Hi Stanley, Jim, and Tomer,

We are moving our NPCM7xx and NPCM8xx platforms to upstream U-Boot main and=
 trying to keep our downstream patch set as small as possible.

Do you have plans to upstream these three commits from Nuvoton-Israel/u-boo=
t (npcm-v2026.07), or would you like help sending them upstream with your o=
riginal authorship and Signed-off-by preserved?

- c2a1af8d9adf ("arch: arm: npcm8xx: Add A3 chip ID")
- 3e3eed89232d ("net: designware: Soft reset SGMII PHY on NPCM845")
- c22d01568b0b ("net: designware: Assert GMAC reset on NPCM845")

Separately, we carry a small NPCM8xx board_init() workaround downstream to =
disable the GFX module (setting MDLR bit 3 and skipping PIXCKSEL_GFX setup =
in arbel_evb.c) on systems that do not use BMC graphics. We would prefer co=
nfiguring this via DT so a single U-Boot build works across boards without =
rebuilding, though a Kconfig option would also work if you prefer that (or =
is there another mechanism you already have in mind)?

Thanks,
William
________________________________
________________________________
 The privileged confidential information contained in this email is intende=
d for use only by the addressees as indicated by the original sender of thi=
s email. If you are not the addressee indicated in this email or are not re=
sponsible for delivery of the email to such a person, please kindly reply t=
o the sender indicating this fact and delete all copies of it from your com=
puter and network server immediately. Your cooperation is highly appreciate=
d. It is advised that any unauthorized use of confidential information of N=
uvoton is strictly prohibited; and any information in this email irrelevant=
 to the official business of Nuvoton shall be deemed as neither given nor e=
ndorsed by Nuvoton.

