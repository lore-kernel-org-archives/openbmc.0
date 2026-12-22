Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C3A606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KCIcwD/1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtfKs5gdkz30YZ;
	Tue, 22 Dec 2026 13:32:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c406::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797906753;
	cv=pass; b=iQlHW+9uOiJSSHTiHeK41gFq0q3W9gXxYpXc3LhL8HtwxY+faIhMcWD0Edq/VpNuMVIbIVRK62ZPBPp6Ype/2qe3ZJoF4R7eaLBw+1Scvqdy+m6FLt1H2714BmUtDUXkB4QdgrPcHcTEyu2/C2z7trZXjUpE/2O4hucAXMuGAEDKzbUmiF2VpmDnhB+zKbw/9dP+ICYcs0w1Syb/EAFCYweUYaPQjGq8bxsvZjjDzJHxOCuH93WbIzcVaZjS8spIp+oyF/LBIiaCbfU/jg3hzY8jyC8thVNhuJak9HzDr8A0sWnhm0cLezJTEXHhSW9gWi1yOx8F8FolOlQav31sng==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797906753; c=relaxed/relaxed;
	bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=jXb25Cc4S8mtBn6pAvc2PbT8KK/XJlNAC1SaRSFWs1uR3IFQAmQ9G4w/W1/8fwodLLPNHKS9woXBxDqY7EdtAeyf14NOaH//mNuS7iqbs3yJGbrXp8EHWA8p8e9whB4bTw+FaGH8BLqBkTbzBuMK6xyRGWibVLwCYcy5PAWaaSXTXydWHjlG7fESjuoWOYfGYwc0gH0HRGO+GW4wFCnwF7ZDShQaprilW/HaNlPYi5l+cp3ulI0IZFB6gucFDKm24vrdhsVHpa+miBAGT5qn8bB52+AMjFArwUkkzwwGQ4x0QMWsX4uOHZ6tarHqGh+ofXyjoBM3kEgu9ug1jzJhBw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KCIcwD/1; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=KCIcwD/1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=2a01:111:f403:c406::3; helo=os8pr02cu002.outbound.protection.outlook.com; envelope-from=ryan_chen@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazlp170120003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c406::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtfKq4yMLz30Wd
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 13:32:31 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GGqAcnngbpCWG4AEFUht/aQQLH5nd3iqodOpjAXllhMID/rhCnv7BgzM/eRHkAIbiN54nJq10L2VdcmZ1MCFbihaunxp1o6Uwtew1pcwgkT7pHEHatI6EQIARcXAa2f81oVvpCwAgjyPdJpIJg6ukKeIcMSlBo/X2bjhpzerBjYcfVatgY4WgRyDvdF0VD6ELD7che1Xuq7uTwPokwZ4lYcfCAKqyk4+uqUkkjkFY61C/Hw91flpqov6k/vcRHciJoYZhiDpHHcHouGiiuRJQSsIRo1+jsoXcpBEgg7/3RKvX5x7Nuy6+z/N3K3xpYF2pnsIFn48sqiHvpY8BeoGGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
 b=ud1gsZX7/28oAbJrnhcCzSI2hpigYH9dQVZDEfbAxe4u6JpDPIhWAIdLdEvdJKx86Sz6CKzhN8W+MdJ6RCY8XYAfbQ+j/D9qpUDejNvMrylsS+9S43eGejki4Nt5DJI20e+7S9aRMVioy1s18jCpMZQ/Jf+IjcsOWTwy0cIRrJlqL4qXB15t0FcXx5UC/CqYIL6zSHLjiexKKH6HiCOpWhpGOY2JXWSsShuIy553ThTy8eDMOpS+f5FlKgQhimuBsWzjUSdxbPjC1UEpZT9I+Z6L1Tfk5dbW39POOW6Hs+gEznVXvpOd5FvhmAhf0pzPPpGY1Icb8nyqzmm12bIdFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HIeJYygeTxkA9cELZzdSaAI/whWx9Mk5fVyKB2RjoTc=;
 b=KCIcwD/12wG3RmD3EpCO4L8p/NA714NlBjsQmUEwlPPge2SdarGFKC6adAoen+vlsgvng7eoH8OzpyG/ajipnT9qAadK6ntdrkO9UMA4Uu5JxKEZDREPX2JNASGZt5DZ1zn5UvkG4QsBdgZiy8ZCi5wjWpyfKg7Tspxb3lhRt1zkHpqTBVg4HeAfX++BH+faGGhYhQuoJLJ6jFmaR/BNsvIyJxcJL9b4UwcGJloX8qxkkDKvFbmPjUG762yv0bV6vja2jX0QdiLHQXGT3sUQ8jj07l1Yi6Tm+FscwjCRUf/H0St+iIOHhkctJbIhfH9VVWQS0KdNU8GqJKXzDOc4Eg==
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 (2603:1096:301:ca::11) by OSNPR06MB8662.apcprd06.prod.outlook.com with HTTP
 via P2P; Tue, 22 Dec 2026 02:32:14 +0000
Received: from PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac]) by PUZPR06MB787491.apcprd06.prod.outlook.com
 ([fe80::cb54:55d9:42a2:acac%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:32:14 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: "William A. Kennington III" <william@wkennington.com>, ChiaWei Wang
	<chiawei_wang@aspeedtech.com>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Z-Kevin Chen <kevin_chen@aspeedtech.com>,
	Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, Joe Wang
	<joe_wang@aspeedtech.com>, "u-boot@lists.denx.de" <u-boot@lists.denx.de>,
	"openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
Subject: RE: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
Thread-Topic: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
Thread-Index: AQHdkSFRkoCbQfIpV0aRQDgtIB2lKLdoVrgQ
Date: Tue, 22 Dec 2026 02:32:14 +0000
Message-ID:
 <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
References: <20261221080011.3505787-1-william@wkennington.com>
In-Reply-To: <20261221080011.3505787-1-william@wkennington.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: PUZPR06MB787491:EE_|OSNPR06MB8662:EE_
x-ms-publictraffictype: Email
client-request-id: b3890c6b-2e74-4328-a053-0cd0488a0ee7
request-id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
x-ms-office365-filtering-correlation-id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|6133799003|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 Myh8dhj1Fl+n/eom5zKkRoSQLyseMOJ1VM0aBF0SQU2bCxHesPPCl7qVzBf+kHDbEiGHyimpo+ZsE1v2Tfc6KM0ramCAl50CXJYQE0wStzonTixh2aQElwNz/DSirYXdO7R3fDHRuPSmkph8s16MKVUH6FB3lIL4rdO/Y/TJUiMNz2otPFeBYOiDr6EyiplSsQLZGfnBrFNH0CqXxGBf5lv4Flqsly7hQU7R9TLxSFSYndyprhfoXjYKD2uZfbNQBv+h19+iKrnikw0TJ+lCnU7gzZV99OHpeex44fl0WQ/J++xp9DqTg/0Ie8TTHr5Liy2LSSAgeb4mBpZ5pEPJ3/R/CQIeDIgxOwBdNFpBAehImQZt92cd1lvEligcuLSdMAj8EY5Nhlww3KLyPi5VqATBOrQSNIv7ikcGFbM1yVwszNq0tRjaB+2WZk23gLP0ChckMAIiPvzuLAddsSU3oz1qgFhP4AIW2p7HBl8YNTkfuS9PE5jThsfROZraa7c+l59txmsNffXaDkY2SK1Bzdisvus/2Bcgytcb8P+UUzXxxmp6ohSBrROdTJuYFW+KbCY20jC/+bPdZ/3cqoaRj3ojfnX7DaLZKtJrWeaiJDGilN3PB2uW7fa+AOJtoTEXP2q98HPUeOuxPfTsrIuFbNLWOQG2Qeo5ee9VEO0IqlGtt2ZOESqSZ8XsARVSBXhjLm4ZVXxQ2hsQKtsLMsDltDtSqkIsUV7/1o1qSnaGEeo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?AnWvKoQJoH+6de/2exVevtvEBAHNkfgGSr+pWp+mAYRrod5LUKLDEVjDVc4d?=
 =?us-ascii?Q?BNsTaytgd6vnVL24PJIxP6DXyNImpGTiGa4iFS6QpiQ9phAKhMW1ArTYmml/?=
 =?us-ascii?Q?9Lkh6LO/GrJBZPSwi4hEE1MKVGWBzr7x6C08tX3nBiTU+z/daym0HA1Gjm+C?=
 =?us-ascii?Q?fQ+fiZQUoY7UFG2YmT9V/Ydx/L8Iwve0EajZk44f4Xtt0nD6HgEvVjuuwoMd?=
 =?us-ascii?Q?iB+QHzlVoD4EUPuWxYbrCHVLRq97rgVGkFl2FT18i8kU343ZJTcWSpJegexF?=
 =?us-ascii?Q?ijXitknWuTQNo7CqmaejA1BAPEnElUzIFRvDLjtFOA+cZXkUBxoemHty1KGT?=
 =?us-ascii?Q?F+tqnwM/SmcOnkuPZTkMQCeae67AERc5ARxyq9ggaUnYw6MJ0HIZ9cM3zfMV?=
 =?us-ascii?Q?nXobcJ1yk9yH7QIkdHkolJAsVDWnzxkVaMOnmUlgTSBhwq2bs1RR3WqygEAl?=
 =?us-ascii?Q?UnfdizFCvJNZeZTkcliTLuC3Yxt9zq5GvRySXi5QrIBUNMKH/iyPAKaHAp/q?=
 =?us-ascii?Q?Eeh0P7f7GcflIJiqSiw19LIkLEsCQQUot2T9Y2iGinKr0EVHGEuu+jzToMhj?=
 =?us-ascii?Q?429nJG70lOTA38a14u+7Z9eAj6vrtlLobywlb4pe3oTjbll5O2azmm+OgHHw?=
 =?us-ascii?Q?W+T1O/Bf+8dJ6C4kd9Kcwz0JPZ2qpJnEgv0UkcM1THxN9ZU2RFiGi43oBgSH?=
 =?us-ascii?Q?ThDEBw0o9JeXkFbJZxIFBVafAWeFs3fQP6lwbjPrhRmGYsLXPyZ7qhgcUK5C?=
 =?us-ascii?Q?hTPkscj028bBjJLBNj8SP+PLtm56SjDHhWAnx3dIh2SHHT7EkzuVCS8YbGeE?=
 =?us-ascii?Q?i9jrNm1eltvayzK2IIAVpvL0jeECeLc9uvOJ5p1dHbQaiS1aUJX+JMOxtBcL?=
 =?us-ascii?Q?dPCnzjHqpBNM/oESWnO/wHTrCEzYlCEYeMW+N0J8PvZ5M0tZfpyujYBErUrS?=
 =?us-ascii?Q?M8dJn997WPI+x1ZBBcWQRxd7YeUewN4AjTasv7LhS9qRVhxdsS6hDCgiqzaV?=
 =?us-ascii?Q?2IgohcUglBhKrJ9zkOt1Z0McwvPOTqTjjI1cal2f86gCd8bH7/TwZ8cyM87D?=
 =?us-ascii?Q?6Yec4DGto1kLlwwTtSYMM6O913I+EvnjRtsjnvP2/OSSdHQRiTIbcIZ1fna7?=
 =?us-ascii?Q?cgH8UaF/dFvtHMDnv9CioWnhaFowZ6V+c7XwnfFoQ9+yWj06vpw4Uk8BG4hQ?=
 =?us-ascii?Q?8xoByzrASc/i9ukjU523j4rwJmBlCtwQhCozQYiM0WphYII+bu8Ey2Yqk/31?=
 =?us-ascii?Q?3VtTh6hrEjudKgxQfR5TT/09pdnIeEhJsCHohCEA61YvZZWLbAwJWdsHGyNq?=
 =?us-ascii?Q?d+W0TbROlHO/U7OhTcQU4y4uYRetDJ3PtRClqTgZmnSoOrpbSutIoRe2Bn/H?=
 =?us-ascii?Q?90IHnTkaJiPR9caQtwOTaQdl0ziGhQ/N+yAzxAvMw7SyDKKhuQ61mLtZaEa7?=
 =?us-ascii?Q?ns8ccLunx6/tJG2V5uKNLr4odjgZu3Q3V2dsHS+Jjpj8OvcH00DPeJEzVvog?=
 =?us-ascii?Q?aY7bD5nvz+v/MaVzYlzie/wIsPCKNNHtFL4zYttHjHDex9kONcTg1/OsJaey?=
 =?us-ascii?Q?+cn5Dv97T9iT0z4qyDPFblwAa2Ehv6nWD1FBIwmpTW0qHhlDJnFo8mbPaf4g?=
 =?us-ascii?Q?CX5dagI5zAYFm3hs02Zvt0i8P3AluNBVM9lniKsKCNR+Z3kuTbUpZH6hrqP4?=
 =?us-ascii?Q?94Ja7LLRc0vmBsvgYMU836nckRJlPU+ujHmEzt8k4yGI2y2IBN+p8mnzHceS?=
 =?us-ascii?Q?bmxM/1F3nQ=3D=3D?=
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
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PUZPR06MB787491.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23231575-e224-48d9-ffb5-08df5fd3ca5f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:32:14.7368
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C+I38uqGeUJXj8vHWzNzPbxfpq3UC8p/9N2h0zvupff82tjuvUDDYexzIokJoe9/QpOUc1P/6wGzU+YkzGEOlvcg9Gqw0P0+XpxfkJlRxl4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB8662
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Subject: Plans to upstream remaining AST2600 fixes from
> AspeedTech-BMC/u-boot?
>=20
> Hi Chia-Wei, Ryan, Joel, and Andrew,
>=20
> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
> drivers are already upstream, but a few early init and SDRAM deltas are s=
till
> only in the SDK tree:
>=20
> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>    - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>      HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>      eMMC check before FMC50[1]).
>    - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>      9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M
> reset
>      on AC power-on, A3 UART1 routing, debug path disable, vault key
>      write protection, and USB port B device mode/PHY clock).
>=20
> 2. drivers/ram/aspeed/sdram_ast2600.c:
>    - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>      (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>      req_high_pri_ctrl, and regs->config).
>    - DT-based ECC configuration from e971d16ae7 and fc48a99735.
>=20
> Are there plans to upstream any of these to mainline U-Boot? If not, woul=
d you
> be open to us helping upstream the fixes (either new patches for the
> SCU_HWSTRAP1 bug or forwarding existing SDK commits with original
> authorship and Signed-off-by preserved)?

Hi William,

Thanks for identifying the remaining gaps between the ASPEED SDK and mainli=
ne U-Boot.

We welcome your help in upstreaming these AST2600 fixes.
Please feel free to submit the RFC patches, preserving the original authors=
hip and Signed-off-by where applicable.

We can help review and clarify hardware-specific changes.

Thanks for your contributions.

Best regards,
Ryan
>=20
> Thanks,
> William

