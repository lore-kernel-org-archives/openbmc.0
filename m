Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1DA606A339
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:59 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jktFw4WRWz30M6;
	Wed, 09 Dec 2026 22:02:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796814132;
	cv=none; b=WTmfjW5sLMZbGasAT4Fjs9IwEN0ceinCGoDYM80ozrwm38JBAEMF5ekmdEf52+hHPMtBjOJWhHZTcbJbYFiCwfyG+JG9mIIvgXYE0Qv5HJYZm5u9CcyICjutjEGqNYwqSLAr6H2OsgM92rYnjTnOcc7Q+Dj8dMmUkEjycsDl4lBow4Wrq3MhjSA10ODxCNS7K43Tp7SocqIimctU5j9YrZhxbjctsPi2+7F7j26wD8eHN9e1Ae3MiOoTXsgpzqHnFKmw7Ea8i7faIOaF4FMNnvcJAZFkMsUF/we//fKdW0LldBFa0PGIi0prUYXf5RXPF2+F06D60GILhjkHGF9ygw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796814132; c=relaxed/relaxed;
	bh=G7L2YFQf3tsfo+o92LdCKeY/ezkvpn/onHm84Hhf0Ks=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To; b=Zq56vhgaICKGNS6lj90kqN2gQrZWVeyU8lww66VQ+tMgAfREGJrNzHRQU999Q8dORxf6TEupY5TBvdhK1+mDs0vWMz/TJDSzjIHpFgPXFIstdXnrW7W8WeRBIjCOkF7NC3aYrrsNJyp53VePY4jajasCimb5tXwuqVujQcVMYH98SdxBliQf2Kh41SPl9YN+3GTRZBlSYS4ZVDR4dioLS+ODKnRE8ZSda3j5VNtcN5Sa8/DqaBa7XToR9AqGjeOJWTUy7Pqs0o3tR9nnSOEdiHz45IY3myyFNrQMnlIsaRDYO+Ky6JSHWkc/HMDaK1REgJYaB0MjLsvY581xRxhxAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jktFv300Tz30Cj
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 22:02:11 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 19:01:53 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 19:01:53 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Wed, 9 Dec 2026 19:01:12 +0800
Subject: [PATCH linux dev-6.18 3/3] iio: adc: aspeed: Use syscon phandle
 for trimming data when available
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
Message-ID: <20261209-b4-adc-ast2700-dev-6-18-v1-3-cd52c6a2b76c@aspeedtech.com>
References: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
In-Reply-To: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796814112; l=2702;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=cbvIjG+vUumNx6vuZBvNp7sCDaxAbrP+MzFnh7rX0Ko=;
 b=yQsw3rHqfXY3NbPQfnknIZlwVwoYWR5jdEuK56a219yDM/KJrm+qB/2olspS3ZO/VzSp2hZwX
 3dtznQfisPCDpl9nggUsF1VT/yfhW7wobOXFHxbwY0Y2lNPfrKsHJ8L
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_adc_set_trim_data() locates the SCU holding the ADC's
reference-voltage trimming data with of_find_node_by_name(NULL,
"syscon"), a global search that matches the first device-tree node
named "syscon" regardless of which SCU instance it actually is.

On AST2700, which splits its SCU into "syscon0" (soc0) and "syscon1"
(soc1), both nodes share the same node name "syscon" and only differ
by label and unit address, so the lookup always resolves to syscon0
even though the ADC's trimming data lives in syscon1.

Use the new "aspeed,trim-syscon" phandle property when present to look
up the correct regmap directly, falling back to the old global by-name
search when the property is absent so existing device trees keep
working.

(cherry picked from commit 4e7007317fdf83b5201f39afff5adfa0292fc707)

Fixes: 9d8b88ffb773 ("iio: adc: aspeed: Add AST2700 ADC support")
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
 drivers/iio/adc/aspeed_adc.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/aspeed_adc.c b/drivers/iio/adc/aspeed_adc.c
index 49498ac45eff..87cffbf8941c 100644
--- a/drivers/iio/adc/aspeed_adc.c
+++ b/drivers/iio/adc/aspeed_adc.c
@@ -201,18 +201,29 @@ static const struct iio_chan_spec aspeed_adc_iio_bat_channels[] = {
 
 static int aspeed_adc_set_trim_data(struct iio_dev *indio_dev)
 {
-	struct device_node *syscon;
+	struct device_node *np, *syscon;
 	struct regmap *scu;
 	u32 scu_otp, trimming_val;
 	struct aspeed_adc_data *data = iio_priv(indio_dev);
+	const char *propname = "aspeed,trim-syscon";
 
-	syscon = of_find_node_by_name(NULL, "syscon");
-	if (syscon == NULL) {
-		dev_warn(data->dev, "Couldn't find syscon node\n");
-		return -EOPNOTSUPP;
+	np = dev_of_node(data->dev);
+	if (of_property_present(np, propname)) {
+		scu = syscon_regmap_lookup_by_phandle(np, propname);
+	} else {
+		/*
+		 * No "aspeed,trim-syscon" phandle: either a single-SCU SoC,
+		 * or a DTB predating the property. Fall back to the old
+		 * global by-name lookup for backward compatibility.
+		 */
+		syscon = of_find_node_by_name(NULL, "syscon");
+		if (!syscon) {
+			dev_warn(data->dev, "Couldn't find syscon node\n");
+			return -EOPNOTSUPP;
+		}
+		scu = syscon_node_to_regmap(syscon);
+		of_node_put(syscon);
 	}
-	scu = syscon_node_to_regmap(syscon);
-	of_node_put(syscon);
 	if (IS_ERR(scu)) {
 		dev_warn(data->dev, "Failed to get syscon regmap\n");
 		return -EOPNOTSUPP;

-- 
2.34.1


