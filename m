Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F891606A687
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 22:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hsFmjmay
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdfXn52FBz2y2b;
	Tue, 01 Dec 2026 09:56:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796045119;
	cv=pass; b=YHIX6QUSn6z6ER0G1U3nbbMRzglRsaH6qpPUgls1ffVxxSispj5VeGKrzZ2pw63jNui59Nl8rludD8wtw0HDwSDhCRbYrvXl2k2pkr9WnHWMuM1kdxDu7SSVV6vQ58MPnS02aDtY0uvbLMaBgENp9gsODx6E3tuQhKMmDYH7pnomPLShlutlMJxq+v+PtywusiqBCt8/q7xG1fPpbcFqJVURpLCXkZVd5jhfCV2kaKUUvnpbCcfgbXdmjybkHeeBnzJRizzJIY1g1vGj0Eur/u/y1A2toi+a1UlyE5KdvspMvc7mmziLkAA5H21zGPZXuWX8V8NYENbzLxLXwc79xQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796045119; c=relaxed/relaxed;
	bh=VbRvHjwbdR6xgLNxa9Dee3W3DWEJKuoB/hvB4ifC2H0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=kfIhAsxJN+HvZGUryFcn/PWUaxbvQ2+sk5YqHk+m0+bA8JBFZ04xwdLzD8hMBTTDnewvJ3IFFDY2+nqykEZ7UZDcM4qjhUXT1Ix/+9jLzrWHiZDK859gqVGOaqkZIBS6QfIOwZkxcTXG8Zk9t+oalYfV95UfrwZkeJD2N3RS9BRq+oXipMnEKQoYID2vkifR9L82stT6RbIIWYY7jqQPacqojNyuJtB0PiUhf/wHXjGmtQ5+U0bbzyz8reg+w++TjC6minJCj+qp8DyFUUiJAdjfvcRM8aODkoo/NKZoPrKuZSeNC8bPL19EyrQZiXvGfx4RpbrjduYqn/MesRrCcQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hsFmjmay; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=haibo.chen@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hsFmjmay;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=haibo.chen@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdPsB00yJz2xL5
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 00:25:17 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cJYWJ0AlzqWQfWiGswR1fC5BeVueZRPFTB8snxKUiTO9SaE2nteGuZmEIDn1c1OdEeft631G5sFdo771k/PmDBzp9jfyxfO2BKAR24QwVckVpbOQaeFWBSSgXt0IH6EYSj9xgJZxAUj2u38jl1M23slZ0Jhc0ZpqE1KQ3OGleO2C4T+5tTxzIo1k5oZLj1whOq/kTeCGNADExAgO26EyrfHr0Ke0yuFvO9Qe0w15iMTXqSpv15b1yB9LzHKIiMGNR4xWXatqCmpw2hZh5WTCUusEWuq/PavgdIu6UL1IRM1rdnfEThjWoEkU15KrByYpJkmvYoo7/NAXcXja38cUBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VbRvHjwbdR6xgLNxa9Dee3W3DWEJKuoB/hvB4ifC2H0=;
 b=WJMBgVXSpKRz63ZWuq4dX0zrYQSREA7XopBpHq3gOz+OMXTtDhbadMIFyN+HfWmCf8B5kWF1tm0NBpOb+oecPFwsJeTZAOSJbR9twrW8mhd7+mc6zcV4XNokcxh2g+KdYpeeyUvkEEKqXqla+8RRxuiGAOOgH/D997S0kNiPoJvm2c1DvwrSXTO0jQh4eLzFodnODdVxXPzlhlRxYBfI+ASQ0Tk7M5BidCbvdfJtgTzNQDA43nhtGUHF0yYOLv9YWvNJZTQa6jqgqTKCw+4lR6BtD0Tq9Xx9QznWwXzr+brgR5W4bhEgPLPtuol3K1J3Iczi3yFQy4oZ51kV/GGA8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VbRvHjwbdR6xgLNxa9Dee3W3DWEJKuoB/hvB4ifC2H0=;
 b=hsFmjmay/3IKIhOPO9oTsSaKcMeweuTfYAuO8nB8yaQ77+35RuAP1pClC272MHboDr1ybiUbS6lHcX5RHJs3b9+C3XwFqS2XNAm7/bcGjMB1avY7dtLiSrmzh2lpNL9LMHRQp0Uk9wtoMKvsuD17rpLe7JAFuom471FrvJmwuUr2hO1jcQNmCpkRdZCXSlgvCftGQnY4c+3WHyhOapTzDJAsWf2fzeiYo+S4EKgnh1CtS/6IFPURTuDTOAww6E4arJ0zPMxJ7Ey9I41/5xkyG24YZ2P1FaAJ0B9eTfWIfwTnoVmU9CPjwYZ84ZLWX1VnR+OaB+bcnoHs4j6c4VzwjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22) by DB9PR04MB9890.eurprd04.prod.outlook.com
 (2603:10a6:10:4c0::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:24:57 +0000
Received: from PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2]) by PA6PR04MB11909.eurprd04.prod.outlook.com
 ([fe80::a4b:fa4e:7fe7:e6a2%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:24:57 +0000
Date: Mon, 30 Nov 2026 21:30:05 +0800
From: Bough Chen <haibo.chen@oss.nxp.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Mark Brown <broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>,
	Feng Chen <feng.chen@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu <han.xu@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	Haibo Chen <haibo.chen@nxp.com>, Jyan Chou <jyanchou@realtek.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Jonathan =?utf-8?Q?Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Michal Simek <michal.simek@amd.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	Cheng Ming Lin <chengminglin@mxic.com.tw>,
	linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-mtd@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org, openbmc@lists.ozlabs.org
Subject: Re: [PATCH RFC v2 35/35] mtd: spi-nor: Express the dummy phase in
 cycles
Message-ID: <20261130133005.r6v4n5lkfuj7sta2@shlinux89>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-35-5c93f5e5d630@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-35-5c93f5e5d630@bootlin.com>
X-ClientProxiedBy: SI2PR02CA0047.apcprd02.prod.outlook.com
 (2603:1096:4:196::14) To PA6PR04MB11909.eurprd04.prod.outlook.com
 (2603:10a6:102:51c::22)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA6PR04MB11909:EE_|DB9PR04MB9890:EE_
X-MS-Office365-Filtering-Correlation-Id: c6d98751-0f50-406a-6b6a-08df4ee55417
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	+1cA7hqR3GQwx4qr0Pxi8ApM5P8iinsTC89fG8bRNWfMKzJBBzXztcDv1XRWuGzpoHaUN5OVMx6vF2O7T7DcJo0R7m9JngydRpkcwlBM4qQ/OXFUk2jqlr1rhAlBloMvEWaTKOiHBzp5jh405nnTUeHGB85JLBYnI2hk/2/A/0e4JImyIS16ikr8XHUbkST/VOEKTN+GQFqxRXjrO//IdP1StFCN3yiSYumnTLt/uLy2oyMdIy7jhY2IvFXvs+rDufUrDTdIQZpkRQH5LXOGV+RGpJGrOVojRA53CkKzk3PdIrpOTGSbNDRcCFZw21H99PTNNqUiePpPhrDqP90MbCITIKVcFH90mEMTwpKHcpABaPYutoFM+jPotqbvBQYrevXZ75QfLhY0tvgYaC4xa5qDfcK47TWz4VFUxTJB3GRKgCuCI40N3sZzkrt/eZ8O9iKbbocLTmfQ5EKos4NYF1p5tZ2dgpCIgsspZif/eEJtoqaqRFszyspnH5logFn/5iC02MB6td6AA2F6vcOYT6rTabUhJUNXVaKKjXi8NCiKfJyI1mfU4bqmU/0xZQm4hp/1Mm5AlDBWbTSEjuvtTQuuHABvQvPQg4+kzy48ZiS19oaujDhWu+VZFkPxv1H45//L2ss37Sd+JjVdLPkqzQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PA6PR04MB11909.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rnTFC0RCqdRVDrj47YWG0x64zOZsqR6z876+DJq2pAXWEvYNa2avh+20Qzie?=
 =?us-ascii?Q?nkMiRKoeSgz9LdMY8mMp+WPfVCkend+L7+IRWK4riGzerNRoBEviByTUzUP+?=
 =?us-ascii?Q?PaCpTJvkxlvfO7VPq95n8jor7i55DckutnJiznumphyCAD3H7zMkIyaEVcRK?=
 =?us-ascii?Q?1ClZOBylcL5r/w5VPYaWev5Bsshdqex0AYPTvLG0ChAHsaePxWQLw4Ky4Jbz?=
 =?us-ascii?Q?yxNxjqJcYaiH3VH25XGTYfWD4e0otFRYASTHMzreUihxU2ptf6FayoLtMlUX?=
 =?us-ascii?Q?f8lb9PH7Q/D3m+LAQzKe2XVzrenQla60/gBVMlidIYqLARFG5aJKDTU8B8yY?=
 =?us-ascii?Q?3n5Sy0M6YTj5NFOweEy40fmkuxhGttZUMsY9OOoTzIiXKuAgFa2rJGpyrlbe?=
 =?us-ascii?Q?8s+ggwCSsWW8FUZAOXTQbJughZqUkOv5gYD2JWAjmIYJbnc3/79iWbXY0abR?=
 =?us-ascii?Q?J5UB0WTyOar/gigSIu5T8MfPGS3IDmV8RlAMnWLGo5K5V2GOBFt5xux+YIDI?=
 =?us-ascii?Q?vf9R4kMfga/MF4KUcpbSlniEv9LO4WuIfTaTq32VkFbopAXlKTwPfLHZrkig?=
 =?us-ascii?Q?5FUz/fEwFS3oNiPbPz6Qaa2gDAADMk+7C4hbX0B4r+8S/2NkmnazcNlTYPmb?=
 =?us-ascii?Q?Kuesw/mASBWhC5Uq0N/9WgQ8uzY2BkgbxfEc0sPt71zidL8p0kEYsqUwmBj1?=
 =?us-ascii?Q?DtJ8aJC6VstFL4xh8DrtOj2FyqjJYtpbVbEF6wJA/IlQSx2B/26xu0lN/24E?=
 =?us-ascii?Q?ALi9K8OlS3U9BqFr4Ze0wSb3AHbJOR5Jx97BGNI2kMq2rBADl7Q4j0mfZpd7?=
 =?us-ascii?Q?DQlidZPilvwB4BO7YnE83W9um1zLAJ9rzGITK5FRefMqcgIK6XO2ngAPnxmB?=
 =?us-ascii?Q?Hy/RpBT7hv7OCeaIR7gjllGuxm/kasQuHl5Xwutwaj9DyFR/oJzfoE0qmQA2?=
 =?us-ascii?Q?cHHUq0K2aI6bhFk4CSNtwlnWxNlVwCgUI/2LHeSLy9xX1fqp3JXPUqhomTxE?=
 =?us-ascii?Q?xjIE6RQKctKA8ixcuU65eGbflMdNanul4njPcaOwA/qvDkMVgSVc/63iYKqS?=
 =?us-ascii?Q?sQFjg6oqW5bKrp8LSnrt8NE+Os2l3Wkq3nzDCjFuMysWsAlJZUg/v5ajH6hc?=
 =?us-ascii?Q?NAQiVAfIeK8cLCLC5Z7sNaZJ2NasZ5rhxTNTJqZ/Zik5RuoR1CeiyiQwLVMJ?=
 =?us-ascii?Q?6z/5p6BYklV9IuqgucEA/8YQaOKTZOfDwiYcXYXhWa5tLPW0CCF6CuiAn8bo?=
 =?us-ascii?Q?XgOXTlyNaXm+R+U13SirLqBjWW+PFPdv9xwogn//KB6vgr2YZkQsdktiZmoQ?=
 =?us-ascii?Q?ZiwVO66kGK5uPgba02KQwurOFFIIQOHmJ5OSB67SxhOjkTzf/MOHXnxoEE2z?=
 =?us-ascii?Q?kD+YqKVRUiD6Ik9AKM6sHTrvf0aTEjoWl4Es4GVfaELEPujYgYTa1unTgVbw?=
 =?us-ascii?Q?Il+tJtx+xEGUkUKMNUqIxxeHFloxItACu0Yy5tjUG70D5lOheIKTcHR59LuE?=
 =?us-ascii?Q?Hfek5ghcaJCMY4joUjE/4Zd+uQGNaxYVEzHLE/HySftFDBpYttay9UUJRgc4?=
 =?us-ascii?Q?CnId2k+B6fYOsOHiaUV3Fwa1hjLOv5JJ7wZQKlasDyA2w9RDJdTeX9zNxwv+?=
 =?us-ascii?Q?5LCHrGIHXanT2wXnykIcoFzBIymKdEb8QnnDXPKOGR1vNCkcFoyCyh47TfF+?=
 =?us-ascii?Q?+qFBqjltcZhlWHPvWQWgkrXtsC4vnjfRbSNn8IPAEOJc8ZUbetWHm74kdm9B?=
 =?us-ascii?Q?6YwYXk+oCF/A2uYtjujpvfLT/afJc5RXgjZKeNnC1iWK3J3ngLcs?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6d98751-0f50-406a-6b6a-08df4ee55417
X-MS-Exchange-CrossTenant-AuthSource: PA6PR04MB11909.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:24:57.7104
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A12eXVCzmRuu+VIJgD78SRO8iWYo+Y94ibFjzXE2S1Jf2r73XFRjmgNR47PnyIbpCx0vvaicKNUNADeqhpCQeZ5DfcAlVYeBewqNK+E5dYe+0F9AwJxEawRP+gDatpjC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB9890
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:22:57PM +0100, Miquel Raynal wrote:
> SFDP tables and datasheets provide the number of dummy cycles, not the
> number of dummy bytes. Set dummy.ncycles directly instead of converting
> it to dummy.nbytes. Depending on controller capabilities, this may help
> supporting more use cases (typically Macronix 1S-8S-8S 20 dummy cycles)
> while performing less useless maths in the core.
> 
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>  drivers/mtd/spi-nor/core.c      | 36 ++++++++++--------------------------
>  drivers/mtd/spi-nor/core.h      |  8 ++++----
>  drivers/mtd/spi-nor/micron-st.c |  2 +-
>  drivers/mtd/spi-nor/spansion.c  |  8 ++++----
>  4 files changed, 19 insertions(+), 35 deletions(-)
> 
[...]
> diff --git a/drivers/mtd/spi-nor/spansion.c b/drivers/mtd/spi-nor/spansion.c
> index b1b14ed0fd46..96bb2383448c 100644
> --- a/drivers/mtd/spi-nor/spansion.c
> +++ b/drivers/mtd/spi-nor/spansion.c
> @@ -53,10 +53,10 @@
>  		   SPI_MEM_OP_NO_DUMMY,					\
>  		   SPI_MEM_OP_DATA_OUT(ndata, buf, 0))
>  
> -#define CYPRESS_NOR_RD_ANY_REG_OP(naddr, addr, ndummy, buf)		\
> +#define CYPRESS_NOR_RD_ANY_REG_OP(naddr, addr, ncycles, buf)		\
>  	SPI_MEM_OP(SPI_MEM_OP_CMD(SPINOR_OP_RD_ANY_REG, 0),		\
>  		   SPI_MEM_OP_ADDR(naddr, addr, 0),			\
> -		   SPI_MEM_OP_DUMMY(ndummy, 0),				\
> +		   SPI_MEM_OP_DUMMY_CYCLES(ncycles, 0),			\
>  		   SPI_MEM_OP_DATA_IN(1, buf, 0))
>  
>  #define CYPRESS_NOR_EN4B_EX4B_OP(enable)				\
> @@ -115,7 +115,7 @@ static int cypress_nor_sr_ready_and_clear_reg(struct spi_nor *nor, u64 addr)
>  
>  	if (nor->reg_proto == SNOR_PROTO_8_8_8_DTR) {
>  		op.addr.nbytes = nor->addr_nbytes;
> -		op.dummy.nbytes = params->rdsr_dummy;
> +		op.dummy.ncycles = params->rdsr_dummy;
>  		op.data.nbytes = 2;
>  	}
[...]
>  
> @@ -591,7 +591,7 @@ static int s25fs256t_late_init(struct spi_nor *nor)
>  	/* Read Architecture Configuration Register (ARCFN) */
>  	op = (struct spi_mem_op)
>  		CYPRESS_NOR_RD_ANY_REG_OP(nor->params->addr_mode_nbytes,
> -					  SPINOR_REG_CYPRESS_ARCFN, 1,
> +					  SPINOR_REG_CYPRESS_ARCFN, 8,
>  					  nor->bouncebuf);

This change deserves some explanation and should be submitted as a separate patch

Regards
Haibo Chen
>  	ret = spi_nor_read_any_reg(nor, &op, nor->reg_proto);
>  	if (ret)
> 
> -- 
> 2.56.0
> 

