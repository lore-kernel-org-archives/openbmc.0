Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C19606A31D
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 11:02:33 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jktFt41Tlz308j;
	Wed, 09 Dec 2026 22:02:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796814130;
	cv=none; b=oejz58go7WyHdWznUD75Z+0Plv5pnAiZr2wgouQzeWC3kzNB67N3iAjgzZ9jpH8Nd6JAXqZU1TBWmcSFdA8GQSo09goo3A5HWahO4EEeKlZowQMpcBX4jLpdWsTP9VNJwBayzpu1XbX7A/bmM58fr2y+dFxRPFxbmROev6tcEIPfhXOmc2o6c0/BPcnNEpBWPlb0e3+9ilOd8UNvnqfTQ+aWiYUdEEytLqu3ir6G9fWJ2xF0ff7jRSwkO0KrVGE5y3vNN3yetmd9McbQc2WbOj/HP/7DLRlmUoF4dw7/TpyWNJ0kIQdugvHNXwIumJmqqFFxMDuHCi3eAAlZapAOWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796814130; c=relaxed/relaxed;
	bh=OBu0U/BYvDgW1Emvppajmv97zm/kLb3tUYEYuvMglqY=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:References:
	 In-Reply-To:To; b=SgezhhDxou9ujqHt4DbcY5ti+2z0FQ+jHDVEO30sliYTuqakXyAv4CQGo0n6i5mpCYI/d816wkCWAni5xBP+A8+kBpy03UoVO6gE8gJf4WIn/yMW0wq5kjHenVeB4DA+kf9YEA/W9LrvAo7KkKRVGXCUcaNXOwCiyIryi/fxpTvDMtUoMOVdHEJt3cuce9uDExLBBDOlfduDDCYf573dwnwwVyuUPUFAIXMOI4Pi8O3eRAC5/18IrGs3e9OopnQjDAYv6bSVMJ8q9jPYVVIaYP/Vrb8Y4fYCeTBJHU0VFJ4gcMlddfTctQ/rhy7oWrDzvp8PTVP0qhOiTfdaJR/QgQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com; spf=pass (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org) smtp.mailfrom=aspeedtech.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aspeedtech.com (client-ip=211.20.114.72; helo=twmbx01.aspeedtech.com; envelope-from=billy_tsai@aspeedtech.com; receiver=lists.ozlabs.org)
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jktFs4T9yz2y7W
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 22:02:09 +1100 (AEDT)
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 9 Dec
 2026 19:01:52 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 9 Dec 2026 19:01:52 +0800
From: Billy Tsai <billy_tsai@aspeedtech.com>
Date: Wed, 9 Dec 2026 19:01:10 +0800
Subject: [PATCH linux dev-6.18 1/3] dt-bindings: iio: adc: Add AST2700 ADC
 compatible strings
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
Message-ID: <20261209-b4-adc-ast2700-dev-6-18-v1-1-cd52c6a2b76c@aspeedtech.com>
References: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
In-Reply-To: <20261209-b4-adc-ast2700-dev-6-18-v1-0-cd52c6a2b76c@aspeedtech.com>
To: <openbmc@lists.ozlabs.org>, <andrew@codeconstruct.com.au>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796814112; l=1372;
 i=billy_tsai@aspeedtech.com; s=20251118; h=from:subject:message-id;
 bh=vJAcc2NqJIyEJdAfL/8Y2me6p0fslV54/yaFwsJwHLc=;
 b=TjPw5mg8JtTIxNj8zvOtAf8bqPml8CgFltz/PbRdj9EWBWYioCO12qGZN6HK2U/bsEB2USZZk
 P1xZgphoS7sDiA63cOwEfn+5500bxf/qNf+Wdk7hWEGg7iGcYNWJZo6
X-Developer-Key: i=billy_tsai@aspeedtech.com; a=ed25519;
 pk=/A8qvgZ6CPfnwKgT6/+k+nvXOkN477MshEGJvVdzeeQ=
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible strings "aspeed,ast2700-adc0" and "aspeed,ast2700-adc1"
to the binding for the Aspeed ADC. These new compatibles represent the
ADC instances found on the AST2700 SoC, which are similar to the AST2600
but have their trimming data located at different SCU offset.

(cherry picked from commit 436cd7712598e9ca07c76f14d1531a1f6c3c502f)

Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Billy Tsai <billy_tsai@aspeedtech.com>
---
 Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml b/Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml
index de7480954381..423380f5457f 100644
--- a/Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/aspeed,ast2600-adc.yaml
@@ -29,6 +29,8 @@ properties:
     enum:
       - aspeed,ast2600-adc0
       - aspeed,ast2600-adc1
+      - aspeed,ast2700-adc0
+      - aspeed,ast2700-adc1
     description:
       Their trimming data, which is used to calibrate internal reference volage,
       locates in different address of OTP.

-- 
2.34.1


