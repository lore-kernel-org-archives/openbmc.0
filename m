Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9482606A31D
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 06:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=o1xh7o81
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk8F32Cj4z2yRF;
	Tue, 08 Dec 2026 17:28:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796711335;
	cv=pass; b=gAhbH3JBy47nIqsUGAQij0qKdeRu2TuZymnbFsPKSUUTt8yjzldifmVFkt2zJ1dO8eKygpgNgU9KLEhRCAFGf8Yl5+DL+XODjItHtlZAffnyUrD9MpWHHlLKKUrPAwPgjqFdE0Z+3TasefYx6Je1VjFdjsdk5nXT5otXfZLB15nih0htBAyQFqrSOZ/U+RnSejJOgIzxrqeLx5vp6OZqr9tlSMed2zCfntnCGN7xL/d0AANm2O7DlXmiy/c1RqvGkFJsQ1mbEGbHSGD431jCXQyUfAeW50zhnJjFfSo77Vgy3To/XiP1XXuqZbY7WPEJouxqQ5bvB+1+0AVJlw20oA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796711335; c=relaxed/relaxed;
	bh=k+82wQhge0tRbwQ3A7Ld7pGkgUi7zdvZdOomz0hreXI=;
	h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version; b=TCDT11RN1A1get7gufzR2oJHtUErCGCMsDRPzX1rkFHszX5VQm2Psudp7APLGALZK+IxHh6ocpo/kzLpWO6jl5JRlCud9EqAZ68tCDu5C1K50svfvWOpiXvjk7wAdn4OkGENjrDtk74DdOzsFyQ+oIc/b4PzCbTTC2+QqnEz9Rt0H/lypNnw/A6mhzNlJDaJzNZNL8cCBEcC63j+zWvkQZpa7RUW17Zf7bBpQ0u2wSnxvo8YKjSMC7fe1TLMCMNW9IqxfDxIBF/+fskiHBQ/Y9joKmn9fFavC5wlT63QvlXSN+hLhzkelFzUcbLSQMGs12yZZsyepALYuXpMhaXW1w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=altera.com; dkim=pass (2048-bit key; unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=o1xh7o81; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=mohamad.asyraaf.azhar@altera.com; receiver=lists.ozlabs.org) smtp.mailfrom=altera.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=o1xh7o81;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=altera.com (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=mohamad.asyraaf.azhar@altera.com; receiver=lists.ozlabs.org)
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk8F20wKWz2yDD
	for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 17:28:53 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fbgz5GrxMfbuxDX2BD4HHQHBV/scZ51U/3lZgmxOBjylVE0tVGnyHlGmYKbn6hBNXqveuAUvX8bO2EANWF3xJunRLVTQayhPKTi7+3tol+8eXkPGYsR53KsdzKAuvyjhIL9/3NtJaF8jjK+WPYniZVcpxLrYsWwyoJl65oWO2OE3Ji+6de+ScvFpWAGLSoRi4LfjXGRdOB74+bM9OF8W74uX2IEEVQDEhAqoRXiT3/gSPjca1FOhhWyJck+WQk7X5CihpfkkieuAf7dmphoV0e2wVq7+IY6vzKaEZROXrEYD4f1rUZnIRlGNL5Rexy+v+hq4VvKvrHDuySmmujX3cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k+82wQhge0tRbwQ3A7Ld7pGkgUi7zdvZdOomz0hreXI=;
 b=cvNPiZye2UNveh8sZxpdwxXaLlxUOkOaEOuanmeTe3I+aYCcK5JgIAF1zTE8+qrtFVMN+kyyU+8f1tJT2OTiw6B/O+FRv67psLKe4dSG6vHm8bW+KeFra4QdR9oHCi0d3QXndYxzvkz/XbKvS0ptCvGKNuJGq/kozCMQ4Q7CEPD8cUkJ6dyajP5SIHlCY5j5kv3qYSIecEl8j+OYjjfxkWV0VCVFAPipAL46lxd82FyK0JJkGUwi5Gqu7ti2aT9gmiRWQ7E+pj7gpDG05RJ2zzXEEeq0o7J7EKy5tfnZL+ARfPKmXPiHmedkjm1xsa9OOpPu+fgD/+nz71c/mmopDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k+82wQhge0tRbwQ3A7Ld7pGkgUi7zdvZdOomz0hreXI=;
 b=o1xh7o81mCyLzs0FOVGnJiyPQLWU6EQCfeBV3pOucmUVYGmxPQ/1OYm4yxTVsPIfpXBrcePULcIIZNhVVOolOkDqK9+At+wRJjkoHbNA30g5d0vYGMYPHlgUjQTYzF7/Bz0k5VrizSZiR0BXw3OqoVun9C5RYhmGMdITWoFUm7Y+9WWKds3Y9iDqzhEEIp9If8AfIzdcs4djqesPLKtTuY1jN0rE9hgILzJq/ctDpd8Gz+YHWtXCFhrtApKehf7a1nVHjyPC80HWamSvCFEC3rqKT4nzgSjqvUWwGLeJuTkUTOnyh8ZFk4S+Gx3uA1Vm+lKYfc7JkAwG0He9aZu3ZQ==
Received: from LV5PR03MB8458.namprd03.prod.outlook.com (2603:10b6:408:360::18)
 by BLAPR03MB5411.namprd03.prod.outlook.com (2603:10b6:208:29e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:28:39 +0000
Received: from LV5PR03MB8458.namprd03.prod.outlook.com
 ([fe80::d044:5b6a:a2a5:cf78]) by LV5PR03MB8458.namprd03.prod.outlook.com
 ([fe80::d044:5b6a:a2a5:cf78%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:28:39 +0000
From: Mohamad Asyraaf Azhar <mohamad.asyraaf.azhar@altera.com>
To: "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
Subject: [RFC] meta-altera: Altera Agilex 5 / Agilex 3 SoC FPGA support
Thread-Topic: [RFC] meta-altera: Altera Agilex 5 / Agilex 3 SoC FPGA support
Thread-Index: AQHdhjNyVZ2x5payE0aTyM51IipXPA==
Date: Tue, 8 Dec 2026 06:28:39 +0000
Message-ID:
 <LV5PR03MB8458C3FEF24C119937A701CBC6572@LV5PR03MB8458.namprd03.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Enabled=True;MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SiteId=fbd72e03-d4a5-4110-adce-614d51f2077a;MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SetDate=2026-12-07T10:30:16.933Z;MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Name=Confidential;MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_ContentBits=1;MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Method=Standard;
drawingcanvaselements: []
composetype: newMail
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR03MB8458:EE_|BLAPR03MB5411:EE_
x-ms-office365-filtering-correlation-id: a1d1d64a-c273-4c7f-6c47-08df54f47f49
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|31052699007|39142699007|1800799024|376014|23010399003|366016|18002099003|55112099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261022115727099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|11063799006|6133799003|8096899003|3023799007;
x-microsoft-antispam-message-info:
 X/+l5polnyN9p5YHEeyBIQtP7EUlRCQ4YAtklF++Vf3WLM60MV3BF6SK9EGl+P1a1gfDSgMmdggkQnUQm9CtJMgi43iKNyCHWGEslLlX4X9cOmN/xcn1pxpMLp2weRydyOoZPcgpZr6PLPR2E2GyLcSRYsCKfm/ai5yZrNo2achM/uHYKViXyHEUXAq/s/wdHMiVif3f+WXDshQnqHqO9zn5MW5OySUh1Z1A2IF6seAfEduD8Y7XeV1DdL+PfGandmjxrLHGlfLFafh588fMR6IGdTR8HnbjmwENCL1evcGHV6BmV56kH46mvXZRXY4Qc99fpZk9ax2nj6jUCvPB3EpPcjN9jHP2MtehvJPl0tqqR+ul7xjCgzV5uc2/r7bqrrZKKP6WD062CRo1Y0JWiv0YoEGBtUVs9sG+czy9QarhwYsLOfd74NjtP158JJq/NG7Fg/m4/gwslvG4dq7YFVFGduwgKfMnBzmwSCvmWL6Zz120UI5cufly3hAFpyJkGZF/waiJnmIhK/CjTIpe5MwaMWMVtLjEYGx4++SAyvgRlL9T8dGY30EjdSThPZ6uwlnA6pjgmTLYqYT/CxFhuxXoAZWzVY4C+pgcoSQ110lbmK+CwdhljzzTOgrR0o1a+ZZogAgkmlnoCGAB7ewT1pJOELoJX21BUhBHwoUtvdnL872tCqbU6tH6ULOj1KIxTrr5N1ULWtvq3ll2ow7bYJO5DSfKJtCR1eCwaoo5cp8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR03MB8458.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(31052699007)(39142699007)(1800799024)(376014)(23010399003)(366016)(18002099003)(55112099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022115727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(8096899003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?z/b12rliV2bpmvEYNmYLesJ/UsVu398YuzrdAHsLStYyMfaI00fNOYEH8X?=
 =?iso-8859-1?Q?YWM0QMncfieu2bDsjWJXlp4TWey8RPGo3wTOm7uz1h0k0koKEoHWHFalcD?=
 =?iso-8859-1?Q?BVPHKjXO4Os6GfyzFgHQZRP4S5LLjCkJfzfcje3TdhGlAR51g8aDKN3nez?=
 =?iso-8859-1?Q?D9ZVOTZTotFGNl+LEqd0SkEnIbaq+gRkQkYONW2oei7AbdR9MZPQwq4PfM?=
 =?iso-8859-1?Q?I7JXRgPcjCw67yXkrJKizL5n3qSRBBbrzocEwlJhqGLX/VLDi6eTYX7bFS?=
 =?iso-8859-1?Q?GpOMycVHE9bQ948YBiq48G7lAhqJRJBKxb82YFSabuSZJhAKG9vapfk7Lu?=
 =?iso-8859-1?Q?LJfN/eRLYdOzdbTUoHfIDaOiFc20uDkIt2gPbSWhCe9LPIxrUnBjPrk6wS?=
 =?iso-8859-1?Q?JiIw/jx4N3vqa9VJ3J846RSfrrAQ7zpow8PO/ePGV5WDgWuVpbXzIUL+WQ?=
 =?iso-8859-1?Q?dGp5ZswRgbIMaSlyD/s3TahYBJ+nIN3nDWiwWniHIlBRP9jDt0AGGXL274?=
 =?iso-8859-1?Q?sMKQa0aSliwRLk2s3OXC+Hl7bixGuMi+UMqqGviz7C/xDu1+J92eW0Fk7c?=
 =?iso-8859-1?Q?/jVZ0kFB6YqhGW29SAK0U5wD32oR3l/FFf6xM37+Kw8u+3pOOch4zegGqP?=
 =?iso-8859-1?Q?QZd+Olo2sgdTJ5AkUNjZjAacuH+wBCkhESQsHmi6cmt0z5HroUMSqgpwp4?=
 =?iso-8859-1?Q?twXPAgltNJGWkNAQ3qncPQVAXrYAh+z7+wZlK1ejwiFJyMoJcRz/Wd0Kih?=
 =?iso-8859-1?Q?Q3Bv6DRTCsBlpaZORxJn8KYOeu8dgcC1u7OW89etw3inMosMTXALNmx1zo?=
 =?iso-8859-1?Q?BSYByDIt6a84KAhKHaULNSwtAqGGmEg+g1vAB7AUgjPIkBV5BVAqL5OzEg?=
 =?iso-8859-1?Q?uaAQ/ytGMzWOfXPsjudDRZgyGQuEdjuaemvC11QD4k7JdkiNmE62ngPZJE?=
 =?iso-8859-1?Q?N+J12l7HlXooJH0qOjmU3jBNIpKsg9Vo1cMlqkCnZ5Hfl2pRua+Q5iv8s2?=
 =?iso-8859-1?Q?kadbnQiZCPyd72kFZLoPx5lhilQKCaYENWdVrDeSZuwA8PWOdKBh/yGz7m?=
 =?iso-8859-1?Q?MxbjjMIbWdn/I6QSbplVxQCyzp//SSf4vq0kEo1D6c4qHUp+jw52NYYJcM?=
 =?iso-8859-1?Q?VTvs2OL1+q4KE0m+ZmsK4DhswExLr6Cn2CaoQm6Sg9cX3U2EXeDPMLf+ny?=
 =?iso-8859-1?Q?2ZEqAaICv64AUWDSKkNvuPw5dDJ13LCv3Dfi0KVNGuxe0s4lHAAZoR8VUr?=
 =?iso-8859-1?Q?xvUPW+UM+4TrWANloC6eeCUFbNVNgjskQO1Rvtagje3Lx7EE+UNmjc15pM?=
 =?iso-8859-1?Q?/YoAGqnDt2at3Yjt2cQWZDv+xFaICA7c2bz4e2pF0CzzReV4Yi/ep2vqt9?=
 =?iso-8859-1?Q?DK1H67AkbMPSCnVWaiPgeOT73Ce5QbBWKUKjjggCPu07OM7MaaUbyFi6sE?=
 =?iso-8859-1?Q?NPM2XwDQ2b9lqSXY4v9UPjoKWtTtT5xM8Nklr0HVqkW6w5Iy/j6afVie6/?=
 =?iso-8859-1?Q?yAe9grw8Zm2yLWViBuJnfvEGea7L1n+GvtEcpqzDFcfDWg2SF0G3VRMuVM?=
 =?iso-8859-1?Q?+YAI+bqHkzng2CXsfCMQmxT8b3VZrudSBjeh53KfPY/2DYkDeBNfqPgzMd?=
 =?iso-8859-1?Q?aHCcF45O6/WPgaiUCsRoLBeNKQaJ3D3T2+K2IynUoaNNsWoJyOesgFrXH4?=
 =?iso-8859-1?Q?im8i8lG6cx3sa4x5jVzOlVQyZQmAw+p/Jw2Qbnn42aGknlb0k+A0Ygd1mb?=
 =?iso-8859-1?Q?/oHLoWKFl5b4pTCR9kTKg4U5BBbocxk8P42cianjwT0qczX2qVRsxmRS/8?=
 =?iso-8859-1?Q?YILO4jflKwuiK5me6z2p4IAgVqF40N2ucW6trPFqT6Yi3fundVx0?=
Content-Type: multipart/alternative;
	boundary="_000_LV5PR03MB8458C3FEF24C119937A701CBC6572LV5PR03MB8458namp_"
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
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR03MB8458.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1d1d64a-c273-4c7f-6c47-08df54f47f49
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 06:28:39.3606
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VzQENRawvPxmJEtWnPRVqeaetkSyL0nXVeHikJ7AzA6I+JqjYI5qk7MxUecmJczT2J+JhGDjonnVazKG9BMXKFjUaHpsgVv2MmZL2mLVVl0PqrCQVJSxLlnh30EnZ4gt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5411
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_LV5PR03MB8458C3FEF24C119937A701CBC6572LV5PR03MB8458namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi all,

I'm Asyraaf from Altera's embedded software team. We'd like to add upstream=
 OpenBMC support for Altera Agilex 5 and Agilex 3 SoC FPGAs, and would valu=
e your feedback on the approach before we send anything.

Background
Agilex 5 and Agilex 3 are SoC FPGAs: an Arm Cortex-A hard processor system =
(HPS) plus programmable fabric. Customers are using them as BMCs, where the=
 HPS runs OpenBMC and the fabric implements board-specific I/O. We run Open=
BMC on our Agilex 5 and Agilex 3 development kits today, out of tree, and w=
ant to move the generic parts upstream.

Proposal

  1.
A new vendor layer, meta-altera, in openbmc/openbmc, for our two developmen=
t kits. It boots the HPS only; no FPGA bitstream is needed or included.

meta-altera/
    README.md, OWNERS, LICENSE
    conf/layer.conf
    conf/machine/include/socfpga_armv8-2a.inc (shared SoC settings)
    conf/machine/agilex5e-013b.conf (Agilex 5 devkit)
    conf/machine/agilex3c-135b.conf (Agilex 3 devkit)
    conf/templates/default/
    recipes-bsp/arm-trusted-firmware/ (ATF 2.15<https://github.com/altera-f=
pga/arm-trusted-firmware/tree/QPDS26.3_REL_BASELINE_PR>)
    recipes-bsp/u-boot/ (U-Boot 2026.07<https://github.com/altera-fpga/u-bo=
ot-socfpga/tree/QPDS26.3_REL_BASELINE_PR>)
    recipes-kernel/linux/ (Linux 6.18 LTS<https://github.com/altera-fpga/li=
nux-socfpga/tree/QPDS26.3_REL_BASELINE_PR>)
    recipes-phosphor/packagegroups/
    files/ (SD layout, dev key)

ATF, U-Boot and Linux are built from Altera's public trees on github.com/al=
tera-fpga, using the same commits as our quarterly release. We continue to =
upstream our SoC patches to mainline in parallel.

  1.
Later, FPGA fabric support and sensor support:

     *
Optional FPGA configuration in meta-altera: U-Boot configures the fabric wi=
th the customer's bitstream before Linux starts. It is off by default, and =
the bitstream comes from the customer's own design layer; none is included =
in meta-altera.
     *
Small changes to shared components for parts we use on our sensor reference=
 board: dbus-sensors support for the NXP P3T1755 (temperature), ST TSC1641 =
(power monitor) and the ADI AXI fan controller IP, plus the matching entity=
-manager schema entries.

Questions

  1.
Is a self-contained vendor layer that builds ATF, U-Boot and Linux from Alt=
era's public repositories an acceptable starting point?
  2.
What is the best way for us to start contributing? Is there anything you wo=
uld like to see first, such as a design document or a review of the new lay=
er, and who should we add as reviewers?
  3.
Layout and naming: is a single meta-altera layer holding both devkit machin=
es fine? Are the machine names agilex5e-013b and agilex3c-135b acceptable?
  4.
Our U-Boot only boots a signed FIT image. We plan to ship a public developm=
ent key in the layer, which users override with their own. Is that okay?
  5.
Is the optional FPGA configuration something you would accept in meta-alter=
a, or should it stay in customers' own layers?

Thanks and Regards,
Asyraaf

Altera Confidential

--_000_LV5PR03MB8458C3FEF24C119937A701CBC6572LV5PR03MB8458namp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
Hi all,</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
I'm Asyraaf from Altera's embedded software team. We'd like to add upstream=
 OpenBMC support for Altera Agilex 5 and Agilex 3 SoC FPGAs, and would valu=
e your feedback on the approach before we send anything.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<b><u>Background</u></b></div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
Agilex 5 and Agilex 3 are SoC FPGAs: an Arm Cortex-A hard processor system =
(HPS) plus programmable fabric. Customers are using them as BMCs, where the=
 HPS runs OpenBMC and the fabric implements board-specific I/O. We run Open=
BMC on our Agilex 5 and Agilex 3
 development kits today, out of tree, and want to move the generic parts up=
stream.</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<b><u>Proposal</u></b></div>
<ol start=3D"1" style=3D"direction: ltr;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">A new vendor layer, me=
ta-altera, in openbmc/openbmc, for our two development kits. It boots the H=
PS only; no FPGA bitstream is needed or included.</div>
</li></ol>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
meta-altera/</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; README.md, OWNERS, LICENSE</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; conf/layer.conf</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; conf/machine/include/socfpga_armv8-2a.inc (shared SoC setting=
s)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; conf/machine/agilex5e-013b.conf (Agilex 5 devkit)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; conf/machine/agilex3c-135b.conf (Agilex 3 devkit)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; conf/templates/default/</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; recipes-bsp/arm-trusted-firmware/ (<a href=3D"https://github.=
com/altera-fpga/arm-trusted-firmware/tree/QPDS26.3_REL_BASELINE_PR" title=
=3D"https://github.com/altera-fpga/arm-trusted-firmware/tree/QPDS26.3_REL_B=
ASELINE_PR">ATF 2.15</a>)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; recipes-bsp/u-boot/ (<a href=3D"https://github.com/altera-fpg=
a/u-boot-socfpga/tree/QPDS26.3_REL_BASELINE_PR" title=3D"https://github.com=
/altera-fpga/u-boot-socfpga/tree/QPDS26.3_REL_BASELINE_PR">U-Boot 2026.07</=
a>)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; recipes-kernel/linux/ (<a href=3D"https://github.com/altera-f=
pga/linux-socfpga/tree/QPDS26.3_REL_BASELINE_PR" title=3D"https://github.co=
m/altera-fpga/linux-socfpga/tree/QPDS26.3_REL_BASELINE_PR">Linux 6.18 LTS</=
a>)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; recipes-phosphor/packagegroups/</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
&nbsp; &nbsp; files/ (SD layout, dev key)</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-left: 40px; f=
ont-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvet=
ica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
ATF, U-Boot and Linux are built from Altera's public trees on github.com/al=
tera-fpga, using the same commits as our quarterly release. We continue to =
upstream our SoC patches to mainline in parallel.</div>
<ol start=3D"2" style=3D"direction: ltr;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Later, FPGA fabric sup=
port and sensor support:</div>
</li></ol>
<ul style=3D"direction: ltr;">
<ul style=3D"direction: ltr;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Optional FPGA configur=
ation in meta-altera: U-Boot configures the fabric with the customer's bits=
tream before Linux starts. It is off by default, and the bitstream comes fr=
om the customer's own design layer;
 none is included in meta-altera.</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Small changes to share=
d components for parts we use on our sensor reference board: dbus-sensors s=
upport for the NXP P3T1755 (temperature), ST TSC1641 (power monitor) and th=
e ADI AXI fan controller IP, plus the
 matching entity-manager schema entries.</div>
</li></ul>
</ul>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<b><u>Questions</u></b></div>
<ol start=3D"1" style=3D"direction: ltr;">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Is a self-contained ve=
ndor layer that builds ATF, U-Boot and Linux from Altera's public repositor=
ies an acceptable starting point?</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">What is the best way f=
or us to start contributing? Is there anything you would like to see first,=
 such as a design document or a review of the new layer, and who should we =
add as reviewers?</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Layout and naming: is =
a single meta-altera layer holding both devkit machines fine? Are the machi=
ne names agilex5e-013b and agilex3c-135b acceptable?</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Our U-Boot only boots =
a signed FIT image. We plan to ship a public development key in the layer, =
which users override with their own. Is that okay?</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 11pt; color: rgb(0, 0, 0);">
<div role=3D"presentation" style=3D"direction: ltr;">Is the optional FPGA c=
onfiguration something you would accept in meta-altera, or should it stay i=
n customers' own layers?</div>
</li></ol>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
Thanks and Regards,</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 11pt; color: rgb(0, 0, 0);">
Asyraaf</div>
<div><br>
<div style=3D"font-family: Calibri; text-align: left; color: rgb(0, 0, 0); =
margin-left: 5pt; font-size: 10pt;">
Altera Confidential</div>
</div>
</body>
</html>

--_000_LV5PR03MB8458C3FEF24C119937A701CBC6572LV5PR03MB8458namp_--

