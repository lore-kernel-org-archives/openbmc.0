Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7916606A31A
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 03:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=IBSF/7kz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlJfN3PbHz30Tf;
	Thu, 10 Dec 2026 14:51:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c105::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796874684;
	cv=pass; b=adJhr1hPhr8Q4ui7G+caQrTCvY49iBnQMlDFJXvRpOY+lEb+T6PwYBWF3AUQWvTfFGh21TUZtr6wEccYfBNmWXZpF5jCbvUftVPXc+2tIxrVEPwlFoUjRK2ykz/b3JSlQNX6T2imssL8JOLd6ZGNVVX91fFoY5D7ZgO1RgD16dqKJ1k9ZG7JP5tHc2hIm6JTAzqlzJ4od/V4pt3tf0T9gUYKNKq2WRvU60J+tanRQsDSyBJJIRZ9miTCfJV5m6ePTxXFQJcFNRWV1cVaMfJq2y91qPR5YX55Y8mYwg09sk8iJ28+2b77R2l9KonXjeBYAi2RzYlR9txtDSBNiEmp3A==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796874684; c=relaxed/relaxed;
	bh=U95xgyC81kRWZPRojGignDqAWiE81EStETCKlS4ToHo=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:Content-Type; b=ildx2gut7ztrxTcZMSxndhErQoUcDW9awbQBda8VCu9RSID5/CugiNV30Owvf0XUNzjaB+Le2T9HdDsc9ZYUMcfuf7xnZ5UoiClKuyWoJ9rmxM6Nfx4rS/pz00GJrQioCGFQbfVrgzPS/PTE2hZ4BXSEX5elyblyxVVARG2MduvIzRwHqmrZqJTVbeMfAO2iY9L+UQPuj/BHl1TQXZaqFv/ez72DN4O27jxo4o0Oyr/PKawx97d498yt7MYWNh+iAxArIGkKhbcCqQtuyYGj8xAsK3egVW3GPdsJ53P6ZlpSGn7ZA7bcRjVfPSuIV4+9tEUgEzuog9QAfK0LVB2MUA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com; dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=IBSF/7kz; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c105::1; helo=ch1pr05cu001.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org) smtp.mailfrom=jabil.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=jabil.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=jabil.com header.i=@jabil.com header.a=rsa-sha256 header.s=selector1 header.b=IBSF/7kz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=jabil.com (client-ip=2a01:111:f403:c105::1; helo=ch1pr05cu001.outbound.protection.outlook.com; envelope-from=kenny_hsieh@jabil.com; receiver=lists.ozlabs.org)
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazlp170100001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c105::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlJfL6qDzz2xqv
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 14:51:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nbxqUXLelVVX+0YL8YWBJ6fnhD54Qac+vIXMI8EIcWX0chxhnv6AfAdnSoFKRT6NdgF3mzsbuv6VfxfZixwXO7lnvoZ5sRc27vzRQkDPVAEvdg8CUJAcuEl+OGKWtLTvbmTCfUExOxN60jSRSK0tKwGO9MPJO0jkl9vHbm6J5UhIZR04ISxqKapVqeNmsN0Dcp3rIDD71yvkuK77ti69BwLjsWwVVqZc+gPFm3KmDzHfxJqh+oliUJYFoG7fWpUYe7q7JJieL2XEfCUK2xhEtKKkx15N2I9F3qqRuS77bvKIqJP+w6P1aXs9e4A3A6Ya7Ws1YhRTeHSdYZx/ez98HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U95xgyC81kRWZPRojGignDqAWiE81EStETCKlS4ToHo=;
 b=S0GS18Ce57wRYf/5gJsSjLECT3pXObqZ9X5N0Afx9STO2/mjt8ogbDXd+Wn8ADvnIfwQYW1yCgz4wylLbgFxMlDQqVULgPFGhSoWBV7cEim57/ittUxDs/p79+ySJkB6NAEotcNMB7fttZNQq9UmSIRdBb/5tkYxsu4gLJoEdLUxYhIYa2XIFSI4foV/BVjWfXKNVO054V7NZYb5WNBIxZrggHcj4iUw6J3QpNumaHyKbSn2cnAMNlDEwwPrp6fiKhQsQzExPBG2U8WabXyRmyftBdSNEF6ge7U0TEHZuY9z8ePv0s6vsSGM+AhuV7cnR/4slFCb2LxcwFtrjjfWBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 69.31.5.41) smtp.rcpttodomain=lists.ozlabs.org smtp.mailfrom=jabil.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=jabil.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jabil.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U95xgyC81kRWZPRojGignDqAWiE81EStETCKlS4ToHo=;
 b=IBSF/7kzkplDEsFPxbWciQDmztYgLlv0lAXbCAJZxFRoTBN733VbkbY+yhytVNJn6qbHuBs0adftBtzcEL9kX2y5rK/boF7eI2kpMxuxIr7Ejb1tyF4FSe3NzpVSfM8KOdk154gHW2LL00na38S37UJhxRgyaClxrAe1nO4BA54bqkteEdxlje5j9g6NcDrkpomzvD38m6WePdU9gL34+056utl6g2uZjxHMw+FwSWTCGXSStwjtqNTL1mZh/zfeb9MwKaMoG2KXL8gRnt9D8YXavY/dp4p8u7cZcnkpRYCWtXr1muxY93iLNMKxfMDr91MzhnvpmpqwKxDJHjTlXQ==
Received: from DS7PR05CA0086.namprd05.prod.outlook.com (2603:10b6:8:56::7) by
 PH7PR02MB10062.namprd02.prod.outlook.com (2603:10b6:510:2f1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 03:51:05 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:8:56:cafe::6a) by DS7PR05CA0086.outlook.office365.com
 (2603:10b6:8:56::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Thu, 10
 Dec 2026 03:51:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 69.31.5.41) smtp.mailfrom=jabil.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=jabil.com;
Received-SPF: Pass (protection.outlook.com: domain of jabil.com designates
 69.31.5.41 as permitted sender) receiver=protection.outlook.com;
 client-ip=69.31.5.41; helo=jabil.com; pr=C
Received: from jabil.com (69.31.5.41) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 03:51:03 +0000
Received: from USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) by
 USASHC0HUB01.corp.JABIL.ORG (10.11.24.130) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.49; Wed, 9 Dec 2026 22:50:53 -0500
Received: from 0BMCAMI.corp.JABIL.ORG (10.11.27.252) by
 USASHC0HUB02.corp.JABIL.ORG (10.11.24.125) with Microsoft SMTP Server id
 15.2.2562.49 via Frontend Transport; Wed, 9 Dec 2026 22:50:51 -0500
From: Kenny Hsieh <kenny_hsieh@jabil.com>
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
CC: <eajames@linux.ibm.com>, <joel@jms.id.au>, Kenny Hsieh
	<kenny_hsieh@jabil.com>
Subject: [PATCH linux dev-6.18 v2] i2c: mux: Release mux_lock when parent lock_select fails
Date: Thu, 10 Dec 2026 11:50:50 +0800
Message-ID: <20261210035050.4082040-1-kenny_hsieh@jabil.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|PH7PR02MB10062:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d9d218c-a251-43f0-2688-08df5670d02a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261021123027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	H7YJK7A/qJJGIUogqIljmvJ/y+5EXGKbQGV0L1FO2aZzBx8tbnmKiqrO7FSw7NjTV8YCxfGWiYeQdz59e+miMuhlG3v2TH0sZA4XCFpRZEVb88oxvjzdW/t/qtspkcFyqQRw6dZcTzBesw7dhtrxjPYaubz4NgNlkzSZTAQsGwC4ZJcfOTZciesHsS5p8gLE0taheBDexTsBZPWoSaOwGryyeL5sQ1S+6VarXVwWjptslmbXZDO2V54adfZCbMFfvi3IC8TTXqXWWk8zbJZsUetCy1i4Q322YVRBn5vw51EsL8OIHTJtuWpS2PKa99nznnTn+re/DmtiOnlPZsvycPWGdzgq5XlfB0ECRrNPl1lxpKbR1yb4CjdB4Xlx1hBn+JK04O/BnBCMzfvUmNJiWk5RdAXlUQzrxnzGw65Gd4UbsdbvT4Z3c6ZzqZOn3wTfZg4GDZ/qzTyusa5ebJ/lxJKydjjUBv895Z/fej/aAOgnpnCxuHxYAxwBBNDNj4fg2Ck5srqiu9fcE2VhzN18F0RX1/bMefnDaZIHoOGan5818AxKymUbon/265x2aF66hezvrO1d9EPMVjoWdyFxNwy5YM+jfLcUOI2jJSwm7j2Y6BPylWu3cgEmCVVepSrWewkWfi75PXudtAXjDfo3mw==
X-Forefront-Antispam-Report:
	CIP:69.31.5.41;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:jabil.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZX9Lu/Xmogb8uufyF17owqWjriDs/QsInf5XHoj4MFAR5F9slyBPjMD8gWda1Zn7Bsr8161QqEA3Qad7fUYg/IanwSop7Ceti6/jXHrd7/2L8mCe3u+TI4gIStNh/2WSvj0IH9gxhO6nDBjM838HzFO/IuGCGvK99MQPHiA6Fq0BYNvLATgASmH3GM427OYbaxWUEcBRHZCo8Q9K3WIuozay1GG/a2xajpuvOmvV8ucY0F0QBtpQfIYhRno4Ihi11rdz/8V2gFiBNTrstcJZxn2FeSyIn6B1J6vDrk7h+LOmyKuSN8HGIge+yhCHfMDwmOZVBLv2me/r0L3aCHEJKZDGhow/c0FR4Gnd7JDCIW4mLqM70krjYzuHkj+4+DYahxW0noBFnyKss3+oBSYWP2DmkIb0XEuakB3IJgBD3zvEoug/s/wcVupBzrp4VmuL
X-OriginatorOrg: jabil.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:51:03.7932
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d9d218c-a251-43f0-2688-08df5670d02a
X-MS-Exchange-CrossTenant-Id: bc876b21-f134-4c12-a265-8ed26b7f0f3b
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bc876b21-f134-4c12-a265-8ed26b7f0f3b;Ip=[69.31.5.41];Helo=[jabil.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR02MB10062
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

i2c_mux_lock_select() comes from commit 75a2309ac814 ("i2c: core: Add
mux root adapter operations"), which openbmc/linux carries. That patch
was posted upstream in 2022 and resent in 2025, but was never merged,
so neither mainline nor linux-next has the function, and this fix has
no upstream equivalent. It can be squashed into that commit the next
time the patch is carried forward or resubmitted upstream.

Link: https://lore.kernel.org/r/20220906202829.1921114-2-eajames@linux.ibm.com
Link: https://patch.msgid.link/20250903155810.2839634-6-ninad@linux.ibm.com
Fixes: 75a2309ac814 ("i2c: core: Add mux root adapter operations")
Signed-off-by: Kenny Hsieh <kenny_hsieh@jabil.com>
---

Notes:
    Changes in v2:
    - Add the history of 75a2309ac814 to the commit message, and why the
      fix has no upstream equivalent (Andrew)
    - v1: https://lore.kernel.org/openbmc/20261209053800.2476129-1-kenny_hsieh@jabil.com/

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


