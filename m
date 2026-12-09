Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE292606A31D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:46 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jktFv47b5z30DK;
	Wed, 09 Dec 2026 22:02:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796814131;
	cv=none; b=lNIQGJXnFbPei1rH4gS6LrmgngthS3YjH5JjBpsRBqtzB7ek04PTUS+5QfTr24WYwX/wW+NMM+gwTI0y06Ao4lOPMoDRelXDgNQ9NCb1Rc9jzYyMazqWAGjiSRiNqgoxMY+QCEGA9LVLO7O8Lf38OJ9HMU4UmKp3IP8MUvYUYLjJK4aBOlLdZcDTfyf9fXyHKqDk8UGtaM9u+lA2VtEYmwIkhuhHlLBp/23xTziH/S2k+FUzGva3FT3dP5Uf46/vXcoV5NtKSBMpPDr8Nxgfc6FjRFMvyqcC1mUTA9Dn9S2taxQaY8Yjd2eJ/XONMt1xmJ16A2OXlbAAOrQEiAEp/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796814131; c=relaxed/relaxed;
	bh=U4e9NqPL91mcvV/lHYCsw5ou9ht1jR9xzIODHLZ3nvc=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To; b=NOMm0uZ/K3E1IE8e1eNvL2cmc8VxTYkqgkaEZ2HiriubVssv2IokYCuY58Kd69IvCVC2yszfZp0ktQqj0JQwn+fbygBzUr5iONntZlUzTB+9ZpY45w4wtURH1kqN0vEuDiMDoWwic4oLwvVNsOGQMy6NEmJioswUef6j0BEDceBXVV0UtFpzS0Ng1LcILk98vYLlcJPmkoBhJ5x264F0ynUD0egTi9/wk6KSO0+fzkxOuAGfqb23P/A0XnyWqDTGZ2p9KTHpgUag+fa4CtL0hALDVEdGRvZghJjp6aEYD20aFtGj6o0C280cD7PhU2oCFr/0L787ir6kRww4QRmYGg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jktFt3D4bz303B
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 22:02:10 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 19:01:53 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 19:01:53 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Wed, 9 Dec 2026 19:01:11 +0800
Subject: [PATCH linux dev-6.18 2/3] iio: adc: aspeed: Add AST2700 ADC
 support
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
Message-ID: <20261209-b4-adc-ast2700-dev-6-18-v1-2-cd52c6a2b76c@aspeedtech.com>
References: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
In-Reply-To: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796814112; l=2746;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=l4K2V5yUwL7QWy4XKzItAfeMa9Ppu8oZgRZG5qlUO24=;
 b=s6v7Wbi//xyOG8pegVwyQQc2XC7JjoejuSCxLPHMiDK88EX7vh2eLoXFaQKSg1EBUEkV6NYMN
 csvASHD1iF1BAYomutj4qEc+WB0q8JgBBWM7vKEo0MY8Jp8BeJgoD+t
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch adds support for the ADCs found on the Aspeed AST2700 SoC,
which includes two instances: "ast2700-adc0" and "ast2700-adc1". While
they are functionally similar to those on AST2600, the OTP trimming data
is located at the same offset (0x820), but uses different bitfields.

(cherry picked from commit 9d8b88ffb773470ea3a324b67e77e64c0fa8400d)

Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
Reviewed-by: David Lechner <dlechner@baylibre.com>
Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
 drivers/iio/adc/aspeed_adc.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/iio/adc/aspeed_adc.c b/drivers/iio/adc/aspeed_adc.c
index bbddd9ac80bf..49498ac45eff 100644
--- a/drivers/iio/adc/aspeed_adc.c
+++ b/drivers/iio/adc/aspeed_adc.c
@@ -693,6 +693,16 @@ static const struct aspeed_adc_trim_locate ast2600_adc1_trim = {
 	.field = GENMASK(7, 4),
 };
 
+static const struct aspeed_adc_trim_locate ast2700_adc0_trim = {
+	.offset = 0x820,
+	.field = GENMASK(3, 0),
+};
+
+static const struct aspeed_adc_trim_locate ast2700_adc1_trim = {
+	.offset = 0x820,
+	.field = GENMASK(7, 4),
+};
+
 static const struct aspeed_adc_model_data ast2400_model_data = {
 	.model_name = "ast2400-adc",
 	.vref_fixed_mv = 2500,
@@ -737,11 +747,35 @@ static const struct aspeed_adc_model_data ast2600_adc1_model_data = {
 	.trim_locate = &ast2600_adc1_trim,
 };
 
+static const struct aspeed_adc_model_data ast2700_adc0_model_data = {
+	.model_name = "ast2700-adc0",
+	.min_sampling_rate = 10000,
+	.max_sampling_rate = 500000,
+	.wait_init_sequence = true,
+	.bat_sense_sup = true,
+	.scaler_bit_width = 16,
+	.num_channels = 8,
+	.trim_locate = &ast2700_adc0_trim,
+};
+
+static const struct aspeed_adc_model_data ast2700_adc1_model_data = {
+	.model_name = "ast2700-adc1",
+	.min_sampling_rate = 10000,
+	.max_sampling_rate = 500000,
+	.wait_init_sequence = true,
+	.bat_sense_sup = true,
+	.scaler_bit_width = 16,
+	.num_channels = 8,
+	.trim_locate = &ast2700_adc1_trim,
+};
+
 static const struct of_device_id aspeed_adc_matches[] = {
 	{ .compatible = "aspeed,ast2400-adc", .data = &ast2400_model_data },
 	{ .compatible = "aspeed,ast2500-adc", .data = &ast2500_model_data },
 	{ .compatible = "aspeed,ast2600-adc0", .data = &ast2600_adc0_model_data },
 	{ .compatible = "aspeed,ast2600-adc1", .data = &ast2600_adc1_model_data },
+	{ .compatible = "aspeed,ast2700-adc0", .data = &ast2700_adc0_model_data },
+	{ .compatible = "aspeed,ast2700-adc1", .data = &ast2700_adc1_model_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, aspeed_adc_matches);

-- 
2.34.1


