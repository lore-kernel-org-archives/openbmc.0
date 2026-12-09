Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82068606A31D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 06:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=vDbIYAKg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkmff1bzBz2yjV;
	Wed, 09 Dec 2026 17:49:46 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c110::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796794705;
	cv=pass; b=oRoc7SEfcDI5nqtczQmZL5XYLjiDi3o7dofYs1F8m/fuVEhEgZzW3bdr96tU4tZtR2ii9etJj4FRfjGwt+F1sE33BklOy7XkC7hqSzPGh4CdEmSlb+Gh0qjIqoTwOlkw4DaPJ24vxsZh8ZkCDIlsLgQBexFBxGAS1uG2shpmszPbth5Z1cz/MXWNWFrzDJLoMcXxhG/FBV0Ha+Yll4mgzVEZVb+DFECuYuiAfjS2wskdPWsTWvO+ujk++yR0pxho30+Op+SsinABkJ5PfBgOyRvb1qXn4XLKxfiLjANRW2u/EfTCBCsCpxO9gJY95hDa85InowxRMJUM1hFq3dp6+Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796794705; c=relaxed/relaxed;
	bh=b6Ik54faFbZ1Wd+DpwqRbPqzkM+z08YCBT0yi9Tlxxo=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=f4hzY5KmLx5a3cy/wHnwfWwqqYV1YIxBx/u+nSe5R1y/6JDoXH4zbfKHbPuJjbauNGxZYmKVutVkYMkw1zl6ZiMDYHZQ58ZsD/Yq22ZwClWxagM6KHzaoNHsx4SDJzn/fX/87dmDvb3/fmG4ViEPqAgtoGZcpLCtxzRpX1h1JZ39R/XuqhA5CsNzLc5PxFJSdm41xn5oZ6QsIToz+LfIhb4Z3ZJ43ZIGBin+HMPfyE+3vl8otYMgGOPubthV2M9N8RQZ8ya9f/GMpEuIm+toc7SXcksGqd4j0pxFUdQp+ukwCFHhMj/rBdc3o06Gux6J7UhYIq/1URPIqxe9WX71zg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com; dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=vDbIYAKg; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org) smtp.mailfrom=jabil.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=vDbIYAKg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=jabil.com (client-ip=2a01:111:f403:c110::1; helo=bn1pr04cu002.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org)
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c110::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkl4H71Rtz2xyj
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 16:38:23 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fgHr8CQtw9TLX3bg3CzpWaTAgeUk6BYWSL+xdYMw84d3/2KYIqL9ScU64EFJLSKyKeniulQDrHYX2Q7FP6KdSSiorLSTekotvD0vz5PKZgW2/8l0xDZYc70pxTyzbRanxwyruYAOq+idjah1NHbADNXhm88ImdJXeMiVhFrq28lMEDut8c/mgGYqamX1GBSbooQ0TTSMAID+v6SXKnHtjkwKoVxF0ZdtC0nJpZ0OSnIOSRJh2UMgtBAh2A7k9JZ3kGWchnTvZAJADyRpXAda3R/WKZAvUetLUHxXK57tWeqAMW/WW4MRzlEMxLQd44+Unvj6K4TQFYUrjygxdAdVoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b6Ik54faFbZ1Wd+DpwqRbPqzkM+z08YCBT0yi9Tlxxo=;
 b=GzK5qE2otOWh0p9nFltEL8rZlq60GOyHcd0RypPdUIxuMcXH46eK/B30Pp/O74SE3e3Hvm4nl8UtxzPpFLYFEsMAZNF+lGkA6Dw5pUp+d51lNrD0aITgcn0EGFeM6cNnwak38LObh9Zq8heSSpx6GpymKkVZHucWXqPOoGlP+AuDd7lTlKI4bcFt+PgIahKnEGoR3T2bwc2u1ppsFZuDm4sS0/pE+Ls4Ud+i6ah8BxcZdNmRe3N3gVeixyu4/g/eyamDu1ccuAMpek5Ee6EdtUdSeGA3UpEkFA5SKVbk2qBppUQ9mPhW0Mh4DuvWR4Lo8Y2mLacl94JzJDGcCj5Whw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 69.31.5.41) smtp.rcpttodomain=lists.ozlabs.org smtp.mailfrom=jabil.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=jabil.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b6Ik54faFbZ1Wd+DpwqRbPqzkM+z08YCBT0yi9Tlxxo=;
 b=vDbIYAKgaL7+NuvWqd4LbWWaiXqJ1a1w4PEHYv90kKfP83W5OkhT3op0bC6b/EHWJEGVYONX5bPeVmRAQj5TVx0EsNB7FusHinzE0U6vlSt1Ex8DqNu3wpKyJNmNmOsqDeQV/V4OUYpMqWhMa0YuUZCwKinZCOIZihTaQy6wOzbNoeMCxHHu0kZ0AeQEH0SWbL4YzF3ofnKJjbWRDPFvE6BIqqm7D3xJXTWPdYVzMxw+BWWjgbC9mInlH+SdrXTDAJ+OSsvi29Eka6oJ0o8Gz6XR3WcG4ty9UTZD5R75vWGEILct8iMxrM8rjCqGb1DpsqdzyANZDVI//hy73KaK1w==
Received: from BN9PR03CA0490.namprd03.prod.outlook.com (2603:10b6:408:130::15)
 by DS0PR02MB11086.namprd02.prod.outlook.com (2603:10b6:8:28e::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:38:05 +0000
Received: from BN3PEPF00022BDB.namprd03.prod.outlook.com
 (2603:10b6:408:130:cafe::d) by BN9PR03CA0490.outlook.office365.com
 (2603:10b6:408:130::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 05:38:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 69.31.5.41) smtp.mailfrom=jabil.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=jabil.com;
Received-SPF: Pass (protection.outlook.com: domain of jabil.com designates
 69.31.5.41 as permitted sender) receiver=protection.outlook.com;
 client-ip=69.31.5.41; helo=jabil.com; pr=C
Received: from jabil.com (69.31.5.41) by
 BN3PEPF00022BDB.mail.protection.outlook.com (10.167.248.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 05:38:03 +0000
Received: from USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) by
 USASHC0HUB01.corp.JABIL.ORG (10.11.24.130) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.49; Wed, 9 Dec 2026 00:38:03 -0500
Received: from 0BMCAMI.corp.JABIL.ORG (10.11.27.252) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server id
 15.2.2562.49 via Frontend Transport; Wed, 9 Dec 2026 00:38:01 -0500
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
CC: <eajames@linux.ibm.com>, <joel@jms.id.au>, Kenny Hsieh
	<kenny_hsieh@jabil.com>
Subject: [PATCH linux dev-6.18] i2c: mux: Release mux_lock when parent lock_select fails
Date: Wed, 9 Dec 2026 13:38:00 +0800
Message-ID: <20261209053800.2476129-1-kenny_hsieh@jabil.com>
X-Mailer: git-send-email 2.50.1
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
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BDB:EE_|DS0PR02MB11086:EE_
X-MS-Office365-Filtering-Correlation-Id: 00eaed47-9f1b-43ea-b9d3-08df55b6985b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|18002099003|261022105027099003|10067099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	pcmjI3Wq5KCcZ3/QY0axC+cm2FwM1brp8uorc6Xy3voJASKmnnDvxXKxYN5+hz1YPG2mNWUEjXH/v7qdg1lf/kWzoZ7d03rWTsu3PPZcx0wsSUGPc7r2rDRg8OTCO7Sa5Rh22wcbtGs+b2phDq6I6mefFf7ZEf/WDtBPOcPlWh8Pm6WlWvR/mPOtv31yqoz+HbydAeVPmCgeW4dIwBDQPAJbClznt3w82LNS/llqGuLML0QI17Z5SgQnlWrR3pH8t3s3sB6CltcwBZ8g2XlAQ/J72KQxEHbuzI3X0eQFSP71NxtFfYCVG5g1kwO+sTt7TXxeAu28EacJBdy//dJ2ObMY6rmvmmRZdp8xFVAN9kKety5WTj8ISNJnI2MMpHNLeCz0zCZcSEBwHuwPy95ZbqrFmvxraT0rQMYtjfK8i9hU9VkOrA75IxBjxWoXalWhgoHpNIbIpdlb5xH0IOmKLIDDFL3n9N+3c3Ej8jmA+0enGuS/gZWyDF2mTEIBn/3kUhPtKaP0j1c67MdQ+Zcl2YSbu74XQ8yI20daaGyDASw1PN3g32HJ1RHLCea4XQMkb84bG4A5ecEgBrhmdlvzdQhqBvcqjV3jmGTBH9g1SBHUXFwhMpvSa2FBn7AJh9Pm2GUtC91oQMGxO+lgKdrpvRILV6yi0237mWIG2CpOsFeiJBMr/TOKc31u+1yVUvg80nYsLt8aXwy2+tIk6GvGSg==
X-Forefront-Antispam-Report:
	CIP:69.31.5.41;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:jabil.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(18002099003)(261022105027099003)(10067099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nghiHqYH0x9tNn8VVnR1lIAHhBzFzWgQTK9Vm7FFAaOOfB0ghKHQzDIQRSIcC+ptUiRNdXvhCtxh3hOBDm8uMVZt1XAxBYF3zHHFDbALVObmtGjpKG8m09jE63JUwPZ+Pt772HVBSJ/xonHg31G6E2k872mARaMA9TI5lCQ0CPCcUq4Qj23SN7oQYCXkFjyBDEBVAqc53aUbv27Srpjho/YmIPy7a+LPBj1Sb/WKaV/bj9S6IhFVwB+0jDQZ0gQA9GftJm1Ik+jGc4KckdLh+zmg23QlirHTw3vvgHWYNOBZr3dp3OBBivnFKT64wELX1GLGYjfvY+kR6W1CZ7jbfqcWcL7xvqQ8Vt4a+VrgmjhholrF3xZabtJIFiGZ4JWP7acqRqhZMV0Su7cUwamaX1Tc6XQMLFD9jXx3LNWAbbOIMNd82+T5WqXNsDeP4Y4g
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:38:03.8209
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00eaed47-9f1b-43ea-b9d3-08df55b6985b
X-MS-Exchange-CrossTenant-Id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bc876b21-f134-4c12-a265-8ed26b7f0f3b;Ip=[69.31.5.41];Helo=[jabil.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BDB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR02MB11086
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i2c_mux_lock_select() takes parent->mux_lock and then calls the
parent's lock_select(). If that call fails, the function returns the
error with parent->mux_lock still held, and no caller releases it,
since the caller only calls unlock_deselect() on success.

Every later transfer through this mux then blocks on parent->mux_lock
forever, and a later transfer from the same task deadlocks on itself.

Release parent->mux_lock before returning the error, as the error path
for muxc->select() below already does.

Fixes: 75a2309ac814 ("i2c: core: Add mux root adapter operations")
Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
---
 drivers/i2c/i2c-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/i2c-mux.c b/drivers/i2c/i2c-mux.c
index 0b97cfed1..c9ae83e39 100644
--- a/drivers/i2c/i2c-mux.c
+++ b/drivers/i2c/i2c-mux.c
@@ -214,8 +214,10 @@ static struct i2c_adapter *i2c_mux_lock_select(struct i2c_adapter *adapter)
 	rt_mutex_lock_nested(&parent->mux_lock, i2c_adapter_depth(adapter));
 
 	adapter = parent->mux_root_ops->lock_select(parent);
-	if (IS_ERR(adapter))
+	if (IS_ERR(adapter)) {
+		rt_mutex_unlock(&parent->mux_lock);
 		return adapter;
+	}
 
 	ret = muxc->select(muxc, priv->chan_id);
 	if (ret < 0) {
-- 
2.50.1


