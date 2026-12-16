Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C25606A332
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=krRC3xZp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq7LF69PPz3cPN;
	Wed, 16 Dec 2026 20:05:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797411941;
	cv=pass; b=cN5rhTcxHAKjtT8ELgY8d1u4gOKmM2XHM2Ic1AyXlYonvgBsscwCAv7ZynjxujqDsVjpjxtMBe+uyaz9BuYzAppyDXNBnDD8AZmA/lSFpA1leFh25dpSIWE5zxFRhL7czzaZC3WUxSUXa6BGE0m+zLlCsyrDUSPQau9FQtvKHbvZnbF0I7eDAMZBY3B8xpyiMVKR+PlNiiSby2X58nEDqaKXjlrFlNkaq7MEWLi2dMpPQHjmDuhzRnDWwN+rjajDzMhqaNp2Zwd5Sr53BglhP9faOZGWDSlIA3QO0+Fi9P9y2IYyncglLUECifpBai18t456U85CeR6q2TiXj/dpWQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797411941; c=relaxed/relaxed;
	bh=KZ6apzRJ5pH8CuupfUaDnjk5Zme/Ya4HoenKqe5jULI=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=IsuFL3Hr75qMolSoQnVPz67ipl0iu0QDjicX0HXY3nbww8THu+lg1VeJi/nDspcmWULAggK6wjrAw3N8qazYBVrah+Mfv1fzCpe7C7yS+GWtMZGFlMXLVRyK8S1mTzDTobiU3UQYggKtbxMfxPLqMLa1O0vw4w7Y+ULHRzDk5wdlzMaDl4oIvyeHhLtabbmGi6V/sOrAQ37Vf47XjIb18/v5bFYLH6aPAzA6Nb/eJ6E1PR5I9LAJ+bmXW+Wm175MgfP6l2Fme91RcC5sG2ndjz2HQdyF9PWYp5/JeRfPaMkg29OUfRR6bemRxBEV7yb+OaqcnCIGpuQ6OSYjphtPZg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=axiado.com; dkim=pass (2048-bit key; unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=krRC3xZp; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=syang@axiado.com; receiver=lists.ozlabs.org) smtp.mailfrom=axiado.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=krRC3xZp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=axiado.com (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=syang@axiado.com; receiver=lists.ozlabs.org)
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq7LC6f1rz3cM8
	for <openbmc@lists.ozlabs.org>; Wed, 16 Dec 2026 20:05:39 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XDUSRwhP7EB8e2XE81EURKSbujczOz1DN5150D5SpjW7RMNKh83QrTKdw4OMUoJRn5aGq77F0gpCjl7qxyUbLlgekMBsiNSSi0lOiquTj8gxS8MLq1EdJpbhv5ScElDnIYyFjYW2USQwZabym2VaorG+MGbF7YvGjC+Ku4XRwt1RCHSk9UsftYX0P6yUhAXD5SPc0dF3J34/sO7w+Pj2Bs/LIMsvlHfl6vpyOYuIZgF+i5MHk+NtzXXyG8JbwSjS/mYM4ErHoa5sApK8+RJ4TvHf9SSg6G6LK5d+GfLJ/a8ShsakJqQb6HRoab1Anzzdkp1fHiHn8p3Qscy7C0ys5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZ6apzRJ5pH8CuupfUaDnjk5Zme/Ya4HoenKqe5jULI=;
 b=J+aZjwJ+TPRN+OpAQb68gnw50ueH8VNXrRiGNm6CXSjZXRwst7FAZt/but49JE10K03oNSbzytRB3AKIehw7lnTLn2yThrBWjJlQ3Pv9Yi+RQB1Ml0QfOE/EHDuZ401BlyDkmZ0e8o4WvkzCerrUbvOtfbJdRAehbhSYkRgTq58AYXduc2EkGTkE93MePnQPE8xtCJfGTrWanHu3Dw8HeTvagI61vvvAdIPykufWXLbX9hwhmT0gAKsahARKXiYMiw7+UELL3oPdRlklXLMyLujhxInR8ZeH8dJOqS2ErnST5w3GWB0Apa7j9Rdjx7NEQNOaYDmPaadChlv9bfHAAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZ6apzRJ5pH8CuupfUaDnjk5Zme/Ya4HoenKqe5jULI=;
 b=krRC3xZpDTcNZRUYiTB8xN/6LtzGdrQtvJsap92bb4LZPCWi3w1i2qbQfpVH+Ors8Oo7NS3qt6ofIdk5mTp5JqSBNtE0gnzuXJS7Jhrd41ivy9p+JB30pRVhIshOelV9ZfLj/szyXG2VFvylwfQqEXqRR4/8ugkiO2QCw3HNDVW2uq+3bzWoj/RcSYZBb/uwhlfR/80N4HrrZugyf+x94czPoR9ci2xigBFM4Fse2JvjKwq7r3gIXti5MqQCGVwJ8FT+vMa4LYBmRDj3v2CKT7yU15E8Y/VLsuUJbJNcuPEO9qi+yAcvpPhggNHPAxlm6F1U18ZAseqMHbJaOzxv0Q==
Received: from BN9PR03CA0247.namprd03.prod.outlook.com (2603:10b6:408:ff::12)
 by MN2PR18MB3480.namprd18.prod.outlook.com (2603:10b6:208:265::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 09:05:22 +0000
Received: from BN3PEPF00022BD6.namprd03.prod.outlook.com
 (2603:10b6:408:ff:cafe::34) by BN9PR03CA0247.outlook.office365.com
 (2603:10b6:408:ff::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 09:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN3PEPF00022BD6.mail.protection.outlook.com (10.167.248.101) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:05:22 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 648914186B5B;
	Wed, 16 Dec 2026 01:05:21 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Wed, 16 Dec 2026 01:05:14 -0800
Subject: [PATCH v5 1/2] dt-bindings: i2c: cadence: Add Axiado AX3000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-axiado-ax3000-cadence-i2c-support-v5-1-1bee67d20069@axiado.com>
References: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
In-Reply-To: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1096; i=syang@axiado.com;
 h=from:subject:message-id; bh=1LFxn0ZPb/qBrHcL7YKwyEnjpkdN79o868HVZKdxtic=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmylkECOiUI81ZOa2DUVpE4Y2TlMuZzFoubFFRSltNiKM
 yZt6YaOUhYGMQ4GWTFFlq863/JP5mrf69y7shRmDisTyBAGLk4BmMhuMUaGVboFM7O3vnuoeGrF
 tQmW/WpaX/qZ3xydNH2zm5fPpK0n3BgZ7h1Qe/W+8qjl17/s743ilu6aV7ij83jF2T+nTnHXb/i
 swgEA
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BD6:EE_|MN2PR18MB3480:EE_
X-MS-Office365-Filtering-Correlation-Id: e61f22b6-c8aa-43ca-72ca-08df5b53b71b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|34070700014|23010399003|376014|1800799024|7416014|56012099006|18002099003|22082099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/HNbiHoBYkekBsv3PELIpfogCo3W5u+uPXqUk9a8ThhlG1+TX0mBoO4t3wHLR3OqdlfbBrFLtfjw1evICRAeQOsjfzsdpF/4dFATHiH6aXeO64yo06FGO5fWocrT3qPb8XVANeHTUIlABLZSnBnbmKrP83ZMTmBvlmkJporoqdMJnex/Yq12X2O/AFsbjCqWH9VBZJabwToRmJTPgpyJnL1JHS5xlYH42xVXzi9p5bU+Y7Kp4Mnbrhh3cUhUexBl6AGFjvNnvlXhP9G2dh4kgc6J8Jj6IR0sMEbBlC9Tmixtmb6KoAzxMz5tRuPdUflW/tgnab2rQ9AEKxR8Px/9O1oTXv4z3r6jFV8MSxftkwxthH3ZDFJ1sUYBjQG0fOoaWceUWq7Ev70XmuPqo/4fjDqfDsrGMKMdBCWVczjONnX9f36K29UZxcf3lDf0WUI7zpViYqRW/tgz9K7d4BrFspOi+6Z1t0Q2XKxlGqPHWQS1elctmXl2C7dZuLPc+CpGg5YAMhOZnb4uFr7tZLDaeD//PAguUMHyjdbxXZttPK7I8ylETtMC03j6doN+0vu/b4ea/R7aSz6WFvPyxOVbxDB5nG8ZQ1YRxywB0Tpmu7NGSMDrEA17RnYUcjWSYRthzXtdsKRNp1y7D8QeKJze6eyGTBzYsvSgSdat6tITA0rcmmdpO67VBz+o7Fltg27LQ2qrGqp21OG+ECYbPD93HQ==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(34070700014)(23010399003)(376014)(1800799024)(7416014)(56012099006)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OpPD/hQCz7GYYDtxSf4j5rEMXVZJ3CCWgg2/5SiJjthIb9h/TrtwIry6rUrqQVVApGYB44YaSKDgz41BKccyFxQCPHZkw+2XiHpfoVZz0JwFaCrhqipcVukDMoTcc8OS1PrZpshSr/wrisZn6pAKlDeQ7sD6UdrPFFf1EuMpBCbdg1TkkvotvbsB4PG6h3So4QIZIx+eNQtzLVKVOnVaGoAPCqJzQaEOqgZJXkq7MB2w7t72nDFRoKqErhnQdZiLuDnYVeBjfTlHA0oNAFfX2CLu3nK20mE/yeytMBTTf2gUeDCd3EOmID1M+aMsy0jxSJvFWzpwLkmMLkBoxL1sJVcrg9N5ymeAIYJp9WU/f3rdmNtxyJ9mtJnd4zOLxsv2LyJr84mZUpmCc+qKAwlgR9G3inGBai8r9stFC3IpdeoM3SQ+RthexB3b5itLFuTw
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:05:22.0673
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e61f22b6-c8aa-43ca-72ca-08df5b53b71b
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BD6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR18MB3480
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Axiado AX3000 SoC integrates the Cadence I2C controller.
Add a specific compatible string "axiado,ax3000-i2c" to support
its hardware features, including SMBus Quick command capability.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Swark Yang <syang@axiado.com>
---
 Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
index 4dc69d54f75d..d330a34f7017 100644
--- a/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
+++ b/Documentation/devicetree/bindings/i2c/cdns,i2c-r1p10.yaml
@@ -19,7 +19,9 @@ properties:
           - cdns,i2c-r1p10 # cadence i2c controller version 1.0
           - cdns,i2c-r1p14 # cadence i2c controller version 1.4
       - items:
-          - const: axiado,ax3005-i2c
+          - enum:
+              - axiado,ax3000-i2c
+              - axiado,ax3005-i2c
           - const: cdns,i2c-r1p14
 
   reg:

-- 
2.34.1


