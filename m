Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1FA606A31D
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 22:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AhXHOL1v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndjK6wjtz3byh;
	Mon, 14 Dec 2026 09:47:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797150405;
	cv=none; b=gqI64/MJQyY4UwEPzwbDJfgtXPkv+eOXI8/OB4HDmhKYZMdTKz7HNMZDut7wADPBdAhJfCWcE7OwUIIT7uioYwTDbtpyfZmTr7JwrTf3G6TTbrB0WJJf3JXOqotrcCGDW95tNkBZNWVhxZmVkBUr3xBTfqiCaL/bJ+XbLTx/X11GuRyO2MZ750rABuzvZL1pqBR0BoQvkZpBx6a85rme4px/cfU+ocKcqTwiEK/sS5QtXppS/RnHhVFb+w9TBhQqD8CcLLzj+ZBt02+eJsVFiutqHk+VN1n60xaZi2cT9IQFLqHmO6Ff00d1RuW9Dv/lGOX5QIfh632Cw+96u5UaHw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797150405; c=relaxed/relaxed;
	bh=9miGqNHe6U3fCivMta+2DmTwkoPrUqXBt7iEsqCFfVA=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To:Cc; b=VJGecauKsIdPGP0OWbpuJVLg7axvgvXzMMd1zMiBqZgj/4gH7e0vLZUhTtf1Q4nfUX16QhRnkU2Jz+6BGl4RJQkIRVsf/UpaeivTOPKnAgpql70hdbea7qlfPa0GBiUpQCwdxBwHEJMA2MWEs1e3TFxiriD2etniR4s0g/EYSOIxocAqNMy66qRYgVgMln5PGfcmsXs+7PkZqDfEDKtH//mDc6BTyDNoH/TSu4k1XmNSRr4PSgWrXu4d36mW4ADreZNWsUQileKBpUt6Twws2EYJFwUkhubVUek8QWZkSYGBYDqfQGZl38upypJree1bUiCnhSqThDXSc3Y0s0+9sg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn; dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AhXHOL1v; dkim-atps=neutral; spf=pass (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org) smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=AhXHOL1v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=stu.pku.edu.cn (client-ip=101.71.155.101; helo=mail-m155101.qiye.163.com; envelope-from=yuanfuxie@stu.pku.edu.cn; receiver=lists.ozlabs.org)
X-Greylist: delayed 307 seconds by postgrey-1.37 at boromir; Sun, 13 Dec 2026 19:26:43 AEDT
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnGcg06nPz2yMn
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 19:26:41 +1100 (AEDT)
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b844591;
	Sun, 13 Dec 2026 16:21:31 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:32 +0800
Subject: [PATCH v2] iio: adc: npcm: initialize wait queue before requesting
 the IRQ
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
Message-Id: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAItVHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3SRDCzPdMiPdlFQLE0ODRJPUlFQDJaDqgqLUtMwKsEnRsbW1AHx
 BUKxZAAAA
To: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, openbmc@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7e294c03a1kunm516f3d4d14affe
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTRkeVkoaGkxOGkIeTh8fQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=AhXHOL1vDo7IBtcZ5FNOWrg7pby+UeQ+3/HbMkYAAc+T93grL49qUGkkk1LqR6zHNm1wa+V+N5Dm1IPhYQeyHWFN1NHHZkGYWJWvHv5NOl+JJOodnZpuagw9TpSchhgAPENeFk3b9trVFEu+RdEYYas2IK7g7fnBpqjn3ORs27I=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9miGqNHe6U3fCivMta+2DmTwkoPrUqXBt7iEsqCFfVA=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The wait queue is initialized after the IRQ is requested, so the handler
can wait on it before it exists.  Move init_waitqueue_head() next to
mutex_init() at the top of probe.

Fixes: 9bf85fbc9d8f ("iio: adc: add NPCM ADC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Initialize the wait queue together with the mutex before requesting the IRQ.
---
 drivers/iio/adc/npcm_adc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/npcm_adc.c b/drivers/iio/adc/npcm_adc.c
index a25c15b38759..5cad9b8a89d9 100644
--- a/drivers/iio/adc/npcm_adc.c
+++ b/drivers/iio/adc/npcm_adc.c
@@ -219,6 +219,7 @@ static int npcm_adc_probe(struct platform_device *pdev)
 		return -EINVAL;
 
 	mutex_init(&info->lock);
+	init_waitqueue_head(&info->wq);
 
 	info->dev = &pdev->dev;
 
@@ -275,8 +276,6 @@ static int npcm_adc_probe(struct platform_device *pdev)
 			  info->regs + NPCM_ADCCON);
 	}
 
-	init_waitqueue_head(&info->wq);
-
 	reg_con = ioread32(info->regs + NPCM_ADCCON);
 	reg_con |= NPCM_ADC_ENABLE;
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261213-b186-v2-de8410a4ede0

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>


