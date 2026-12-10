Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EEB606A31A
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 02:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=sbEiVajO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlHD63s3Jz30Qv;
	Thu, 10 Dec 2026 13:47:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c007::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796870822;
	cv=pass; b=iaM1QRau8q/+TmHEp56A8BSBqi8UXFO+bx7yxhTJSIzFmVzoXvcwNy8MaPJoejBdaOGY+QHthn5lbp4zYVStA7pN9sL69V1Aqm39A3xPf010qy/DxVBbb4u/3W9gdNKoxl/DBWXjv1XRlqZcwwiqAAdf7Y0Di483CGFkwy37myo2Djv2UOzhuzpaADh2bX2K1ISpYbXYNpq9GLWoLn9YtKIMPc+JGF5AHQcyNfhrjPq/RvbBfTcCbpJIAF/YGnVKF9rqnIbu3o4WqlTxDFKs8ANnQYyg+iXAdZTgQ570oopNSP7gfYoqHeD3ENa2jFT/dwHpxrWz7kvVGElZVioWoQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796870822; c=relaxed/relaxed;
	bh=DqxIf0tCj9hu+SSG8ZR4RxHs1Ncky692RQiiJ7C1dOI=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=QF6rTe5SXcMeBIcJSzNfHAGeaUTTPNx2+6tzrSWvfm4FC3khrC2cbCsEVvio5Hrq4Inrgn4vgfQYGOjja0fHPOyaVyF9X8fqpmVl6vlNzc/4dYG0j5g4qtnVW3aEVzqRIwrh81QmlJZgErQosmzzAvrmMkcs3Z4v66ex1rcmXn5Yl611C/6kT4CMT2UhCuEQxMAaqOJZovqeoqJ+Fzo6xSDfNZLm/VlrJhCkkRksI3tVxvE2OIhtk4GSueYUQNCCYYtJ3yfq0Y4JqHV26KnftOCpr6A9Vk2PqdzyOA7/aproxKu/Cc06/0KgbhoAONH0lQ4fs+/SQYFwlqJFG28ifA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com; dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=sbEiVajO; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org) smtp.mailfrom=jabil.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=sbEiVajO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=jabil.com (client-ip=2a01:111:f403:c007::2; helo=mw6pr02cu001.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org)
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c007::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlHD44dlWz2xnh
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 13:46:59 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m/WAgAk1EybMml4jiLhJqyvg9dGGpSAM13bfi4hDu98yDitgi23bC3RV+lvCD45aon/S11Ygikk6i/s7UeLeKTrglPX9517ACj0UU4SA3ScZ+lbnXeHdkrjjWzDm59cYPc8HnWhQGVCOPDaLAACPxAAWMIrK7vXBd7W7F8+Z+XvM/V3evsP90/QV+2HlS7WgyAcpfzM4sjtT66PUdNgEwPnlGAJZskwo/sHy7xUs4mDyLXrzxSVeh5panMuyF5LnCVTk3LtAjmrRi5BZuwk3KxYcibViA0IGMonxoEOwIzxMxW30TxBNj5n2vGcbd/EOoNlxEHdwiH5W3/FS67IakA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DqxIf0tCj9hu+SSG8ZR4RxHs1Ncky692RQiiJ7C1dOI=;
 b=j2rFmdZ8O+yiT1/DfYbLhWNdolzyOn1VGiuzTQ7fzpkQyniTMoNnPWvRtJ7TZcRITBxlbLURGhSNk0ic3GVh8yBCbAuF+yU4IV78qe8mNx9/rJdLUokOAmCdVZh9fpSELZu8g7YFbiEayFlQBfJN/U840RMlkkA06oCTq14ibBxvddVeKiVu3vf0olH0kfDZZzMoPnDlnINk0b8N1OdLu0ZLJLb+XK9/l8gzFu6D7zP4U/v7x914if+vttthhKlJ4uceTy96rVGpaaxoD+ICZdLPvVS8MmQ8e6E+aqOny1hJVlUaEWflQ3rp/bleMqkxND1A/lIvgT4ukikTlsWeUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jabil.com; dmarc=pass action=none header.from=jabil.com;
 dkim=pass header.d=jabil.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DqxIf0tCj9hu+SSG8ZR4RxHs1Ncky692RQiiJ7C1dOI=;
 b=sbEiVajOjQL47iZFx/YyUNCnpdYcwN9l/ieGdePBMP+U/oyv5VmPyfvbzGk4td5bct3dBzoTS6WNxVPjqqy8Hk6jxovQ/Yq9ZeJN0hEXszlCfUN/w3Ycxt6BPDurq4XhRpnA916q26+rXgflRLP0e/5Zixe5s+/ckzusuhqMSLOUl5atY0Kdfk5hnCh4vwrwVCm9Kp+DIJ/og2ztJ5VKiAGb40wLW9mrZSUrHDyr9Z5hoDxqYSOJbEx3eCRZt1MEHhOUuCQjVNHwxMakV+zBL+1X1rZk1ILszakPXk1eoKYP1zLDoUr3P7Rf2/Ktwxg5fxY0vPPJEl0q5dw37o8+rA==
Received: from DM8PR02MB8087.namprd02.prod.outlook.com (2603:10b6:8:1b::11) by
 BL3PR02MB7986.namprd02.prod.outlook.com (2603:10b6:208:355::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 02:46:44 +0000
Received: from DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497]) by DM8PR02MB8087.namprd02.prod.outlook.com
 ([fe80::6e40:b3cf:7280:6497%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 02:46:44 +0000
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>
CC: "eajames@linux.ibm.com" <eajames@linux.ibm.com>, "joel@jms.id.au"
	<joel@jms.id.au>
Subject: Re: [PATCH linux dev-6.18] i2c: mux: Release mux_lock when parent
 lock_select fails
Thread-Topic: [PATCH linux dev-6.18] i2c: mux: Release mux_lock when parent
 lock_select fails
Thread-Index: AQHdh594nUpPmzIeuU6lKYXlBRo6TrdVhpYAgAAI8BA=
Date: Thu, 10 Dec 2026 02:46:44 +0000
Message-ID:
 <DM8PR02MB8087F9B6914382C8CA350C838E542@DM8PR02MB8087.namprd02.prod.outlook.com>
References: <20261209053800.2476129-1-kenny_hsieh@jabil.com>
 <d0e64e980eb129dc08b341426d685751a5574c26.camel@codeconstruct.com.au>
In-Reply-To:
 <d0e64e980eb129dc08b341426d685751a5574c26.camel@codeconstruct.com.au>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jabil.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM8PR02MB8087:EE_|BL3PR02MB7986:EE_
x-ms-office365-filtering-correlation-id: 00f39a1d-1c92-4573-ad6a-08df5667d3de
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|38070700021|22082099003|18002099003|10067099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003;
x-microsoft-antispam-message-info:
 NuRwvYK/OpEClsUPNy0tnJmI30+5dCpuKFlAzg7r932Ko69i7Gh+Qur7v5Xdpyc2gg1tRxBW96lyMa21yboRnEjxMCV7vwksFZQst5MnkkRUCUeglKXg6mkjmZUTqd4p2aw/3HHkRhrLdopFyVgIOHHEymhG9wJTOtjjApqcJPyqunQ85ydAWESetFDx7LhM4W9rtvl4hr1yteeq2nfzFaFE2+Fvq7yavDXOGh5NXujR5z5rSC+o+3eOJ+nQA+LpEQSW/nCbxFcrjTxjV5TtrYCZpYuB4mC+9/EDVQ4JuCInOuWWlDcaKHDwHgBQbUnmJJfYXTWPoYYqBmcoEayQaPx7Tumf/7Hng9E61d6Y+7cD7bdQYkNkZnijgu12CvsOibybJyrhH+k35aSYVX+63EuMKbsvuLhKf1IrJI0sVP/EyrZthivD/zjVjRMHLRYmhTZd4+6KMSaPiDpbO3XQHKZKSjYzr1M2Z/G+MPdYCsWJKr9tgQaCiOYUjQ17Izft7eEQ9ih11cEh9MKIdhiUH5ImHxF/yAfHk565pIv5y2ue2/L90U9CXvS8/U3b1dzYeNWwUDqwdMgZK75gtGGwAJP8VO+wtLo3vK91b7Pcos/AUocgGCFbyyqzwu0EaQmKbo2TiREmTSiomV6QnQHpiukFH9W1Wa9EhxKx3FEVjMo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM8PR02MB8087.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(38070700021)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RXllQXh0WFloYnNVajRKdTh6UE1nemw0TE5KNVdrWFFqNGtTcWVva3RpSnkw?=
 =?utf-8?B?TzdXU21SbklJVjVNRnZ0cE9scFkxVmJsUExIdEJteko5cEhKSmhhNERpQVRQ?=
 =?utf-8?B?dGFaQVp0NTRsYXB2c1grbGgxSkhxNUtjNjhpNWlUNWV1dlZFK0ZsdVUwRVlY?=
 =?utf-8?B?MUxZMDJOUWVIbzVBLzNIV0djUTlTeXZjYm9zOEl3R2pyN2RmMUd6QUdyZWF1?=
 =?utf-8?B?ZkpMYUc0dG1PNmw1NjMyemtBeWlObUFHdWh2UVFRQUxsVk4rcFBrWFpmSE5u?=
 =?utf-8?B?QUt5cXBEaCt5cmNKam5vL1hNSDkveEo5QmNmbW5uWktwRXE1Z0pYbHpxMTZr?=
 =?utf-8?B?RExQSWd5RE1FUzlLL2FYa2F2YnNyWms4SzcyYXVvbXhodUdha0FENmJGVC9B?=
 =?utf-8?B?dlhLVW0wL2RTd1pQemloVVh4WUxHQS83b0RkVkJiTllBM1JBRlhYVnVwdXh3?=
 =?utf-8?B?dkFoTXdwQTF4YzR5TllqalZmYzVzMjM2Z1pHT3dJMGNWTjI2V292d2twL2d2?=
 =?utf-8?B?Qk5vYjBYWElOTlJkUVUwN1BLaldJdFBUU0dPY3ZUR2lmZ2dIMzNyMXhXZDhV?=
 =?utf-8?B?TnNFeHVMMlV2cU5FZEVFd3dXNm5Ga0tRMUhNOVhMTnJQeGRWUWZmZmZCVFhv?=
 =?utf-8?B?d0llZXk4MHAzVUQvZ0N0TU0zcGFvdzdNeFUzSFdvWTI0TkJoNnF4N21LRVpK?=
 =?utf-8?B?L1dXSWQxVG1LQ3FHdXp3TVVOcWJsOXR4VXRLcFRha0JKaU95ZkFmNzR2ZXhU?=
 =?utf-8?B?b2tmUEhCSjNXcGh2eHdQYytJSnllcDIvdDZZTzBxR3MyR2ZDaU5TWXpjVUlS?=
 =?utf-8?B?MEsvOHYxc1g2aGMxL0tyczgveGhleUIydWJHMjNUZUVrb09aVG9EUXl0aFA0?=
 =?utf-8?B?K216NTlKejJQcWxMWnJIZ28wS09JOE9XTGhSMk5lRjc4a0tCQzhSSVMyZ1Y1?=
 =?utf-8?B?MStKUGtsMHBib3I2QjFjNEcrRlZFT0ZkY3JQazFWVEF3YVlJNnRSR3p2TVlM?=
 =?utf-8?B?K285VWlzTDdLTHV5VU9hSW5tNWNmK0Qycy9tblBna1dLTk1EMzNiUE1sYlRB?=
 =?utf-8?B?NEtNVlRJK2YwaU5PSmNwNU1DaWVySG91OFJiZGN0RkphbzAydVlpOC93V09T?=
 =?utf-8?B?blRHNnpmbkZzaEtKWWlvNS9ybktBT0hBVk5KNXVvRTA1TXFCS1ZrM3hQMzdq?=
 =?utf-8?B?UUg0aWxyQnVWS3JxVkJwd1VtVVZFZXNhdHcrZmJGRFM1WWJjRkRCQmV3Ny9D?=
 =?utf-8?B?OHFnNjcxd3BFQmJXRkhMSk9zaUp2NUpJQjFCMEkzeU9NNERtZDVGdGJpMUxs?=
 =?utf-8?B?RXg3UjkyeWVBSWNyL2YwK1NGQWxFeUJaQnZCRFh3TUdDQlZLenB2dGZTdkZG?=
 =?utf-8?B?STZ5VzNKR2YxK01KY3RHN2xaZGNmakdYMzNoQTdwWmFXbzNOWmtKemRxc2Vk?=
 =?utf-8?B?eXh1M0JZSWFHRWIzVTRJUXp1WkdXQVRrWXZDb2FoM0pRM216T3pESjNiK0pR?=
 =?utf-8?B?dHJqRHdmTUJNc0I5cXcvT3RkSzV0OHdOYWhzeHZWVkk1bUtzM29zWmMrcnN1?=
 =?utf-8?B?T1RCNDRnZmtEUzVPY0YxWm0vYjVYZ1MyNHBsN0xHL2hINVpTaVdudDVmN0Uw?=
 =?utf-8?B?NldZM3RGbGVSbEp4a3ZWclcrS3BaUVZ2REhvYTliSmFGL3NqSWF6QVljNnNN?=
 =?utf-8?B?WnFCYm5zdXhuZUN2MXhEREp6WUdqc1V6TElxQlNBR3dFb1NaWWczdlRLL3Fp?=
 =?utf-8?B?cXlRc1h3bzg3dzEvSFA4VWZZS2c2eG9CTENGdnJkSUdVYlBtVEpYcG5zdXA4?=
 =?utf-8?B?TTRWS2JRYzdHV05MQUFWQko0ZHFYNlJ2dFJ1SVVXaFlpNGJDLzBKcUV6WUFX?=
 =?utf-8?B?R2VxYjh3bithMUJCOXhNbGtlcWVJL1VrQ1FPZGxXSVBnKzdYSWh1WDNIelNo?=
 =?utf-8?B?NjlNOVJPYUU4bko0aGo0dDBXU3c1eWZ0Sm1UUVlZWnlRazdPYi90cnRlZWlh?=
 =?utf-8?B?bVFaVWVSMUVpQkZ6c2ZaMmk5MXRqOFh4NG0rRkdWalIzWi96YjMyWlF6b1Ev?=
 =?utf-8?B?ZEs4TU5jTmtkMlBSWkUyOHp4anVZMEVXR0NqNzNlQ1hyR3JvMlVMZTFEakdw?=
 =?utf-8?B?cGp6N08ybG1QWisyWXA4Unp6NGtMQlFsYXJaVERkeUNqSmJMbEwyL3VKY1VO?=
 =?utf-8?B?U2hjVHFUdHZWOTcwN09kT25uZ3BQL0NBL0JWUWF3ZnFHM2JMaU9PZ05FSWh6?=
 =?utf-8?B?eThqRW54cXlwTDZERm9MV25oZlFpZWFPejNxakFrUzRjNzhhODh1TDV6L1Zw?=
 =?utf-8?B?cE5MT0hxaGtNQkVNWXFNd3QwNWVRRUZhc2VrcnhPeHlaMXFjRmFoZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM8PR02MB8087.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00f39a1d-1c92-4573-ad6a-08df5667d3de
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 02:46:44.5600
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h8rIISee8h7DT56CYOLydndPLzERqQradvh0trvjbg9TsVBtwQvTGBPSCJnWdidjNW1JNpHXJqxAl6oDzCTu1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR02MB7986
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAxMCBEZWMgMjAyNiwgQW5kcmV3IEplZmZlcnkgd3JvdGU6DQo+IEkgY2FuJ3Qgc2Vl
IHRoYXQgeW91J3ZlIHNlbnQgdGhpcyB0byB0aGUgdXBzdHJlYW0gaTJjIGxpc3QuIFBsZWFzZSBk
bw0KPiBzbywgYXMgSSBvbmx5IHRha2UgZml4ZXMgaW50byBvcGVuYm1jL2xpbnV4IHRoYXQgaGF2
ZSBmaXJzdCBiZWVuDQo+IGFwcGxpZWQgdXBzdHJlYW0uDQoNClRoYW5rcyBmb3IgdGhlIHJldmll
dy4gVGhpcyBmaXggY2FuJ3QgZ28gdXBzdHJlYW0gZmlyc3QuDQppMmNfbXV4X2xvY2tfc2VsZWN0
KCkgb25seSBleGlzdHMgaW4gb3BlbmJtYy9saW51eC4gSXQgY29tZXMgZnJvbQ0KNzVhMjMwOWFj
ODE0ICgiaTJjOiBjb3JlOiBBZGQgbXV4IHJvb3QgYWRhcHRlciBvcGVyYXRpb25zIiksIHdoaWNo
IHdhcw0KcG9zdGVkIHVwc3RyZWFtIGJ1dCBuZXZlciBtZXJnZWQsIHNvIG5laXRoZXIgbWFpbmxp
bmUgbm9yIGxpbnV4LW5leHQNCmhhcyBpdC4NCg0KVGhlIG9yaWdpbmFsIHBvc3RpbmcgaXM6DQpo
dHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjIwOTA2MjAyODI5LjE5MjExMTQtMi1lYWphbWVz
QGxpbnV4LmlibS5jb20NCmFuZCB0aGUgMjAyNSByZXNlbmQ6DQpodHRwczovL3BhdGNoLm1zZ2lk
LmxpbmsvMjAyNTA5MDMxNTU4MTAuMjgzOTYzNC02LW5pbmFkQGxpbnV4LmlibS5jb20NCg0KU2lu
Y2UgdGhlIGJ1ZyBvbmx5IGV4aXN0cyBpbiB0aGUgT3BlbkJNQy1jYXJyaWVkIHBhdGNoLCBjb3Vs
ZCB5b3UgdGFrZQ0KdGhpcyBmaXggaW50byBkZXYtNi4xOCBkaXJlY3RseT8gQWx0ZXJuYXRpdmVs
eSwgaXQgY291bGQgYmUgc3F1YXNoZWQNCmludG8gNzVhMjMwOWFjODE0IHRoZSBuZXh0IHRpbWUg
dGhhdCBwYXRjaCBpcyBjYXJyaWVkIGZvcndhcmQgb3INCnJlc3VibWl0dGVkIHVwc3RyZWFtLg0K
DQpUaGFua3MsDQpLZW5ueQ0K

