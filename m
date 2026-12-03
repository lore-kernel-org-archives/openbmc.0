Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29D0606A32C
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 03:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f9/pl0AN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg0gH6lC2z3cjX;
	Thu, 03 Dec 2026 14:37:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796269035;
	cv=none; b=iO8c0XpcdIQJRgdwGlHeOzU79EHVAlZotOFv6gLRTJOcXaYprAnLZJGdCq66LpteSNph8E7kpxoab1p+xR3/Rn34Lb7wfWXrRMhHQfYMr/si1+0A/jnuRDcThPC6xm1I26unydfxNa3vZW6891MT+mXwCgyXmdHivaozZmpnx42SKfNVUSV7t3R2UcmaHwZYnFvvhevfB7CCDo6qLUh3tW2TPTvHET3jm8ZeYTScpQkRta+CVMPoQj9uvflr5apnclOcGvJkQGqf5+PVmfYIxyadtIud7oS/m9fVJ1kf6Db/TMo+VRaa2RRcXeWGh7bcV0AL3fOAkW+za9uzdWTo0w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796269035; c=relaxed/relaxed;
	bh=nhwAd2QT/Nh9Fwklkgdy/CBehO6Br7DAs7iM3xqzBsM=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=QvpEje8E60yZE/8CmpQRAclspqwETgqkh3zbdq+M0XJ6zkJ4aTvzXVbrUK+brgxoX0OlheVqnkGjX4zP8zOxu9tC/I7hUvbQPuDavU+BadQqWxs5ccMmcJK3Txp03O7Yy8IJ8oT7ljBmxd0vF9U8uUMzzCUXLv5tCafT/hkSujIphau61+rPQa1CJYcuTJVgDMEACuOnC4GYYEJDFW5qSqlUtmiXLfFY3b8Jdf9JsyuW5EXg5xRHEuUpCox09DylCU6dy0rXCjZaklKJCrgydkh01AbR7Ol+XkLEha+Uw4RXulzPLkI5Ddc+3/SmQxf96oPjvyHfNrCxrdjZfv6+Lg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f9/pl0AN; dkim-atps=neutral; spf=pass (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f9/pl0AN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg0gC3hy2z3cdZ
	for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 14:37:08 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=nhwAd2QT/Nh9Fwklkgdy/CBehO6Br7DAs7iM3xqzBsM=;
	b=f9/pl0ANvhcYyKQyCiU+k5q4e3T1FJC2M8rY5LXL4sne3h3qCNQLH9mi7AjMf8
	gNiJeyoD61JVB/BVDl0QTJLrvT+QtbGMWh834joOHDmfYF96TmmuVTfFat1SDjFs
	OfcyUKWYsFnHYdKPRhENRVlpJHd3Llgh0TTHaDUfQaBVQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD332PL4xBrRXMFLw--.3852S2;
	Thu, 03 Dec 2026 11:36:44 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: kwliu@nuvoton.com
Cc: Pengpeng Hou <hppiscas@163.com>,
	kflin@nuvoton.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: nuvoton: select REGMAP_MMIO
Date: Thu,  3 Dec 2026 11:36:41 +0800
Message-ID: <20261203033641.59276-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD332PL4xBrRXMFLw--.3852S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww1DuFykKrWrKF15trWfuFg_yoW8XF1DpF
	W2ga4xAFyxWa1rta1UJa4xuFWrAws3JrW0qw1I9w4kuas3Zay2g39Fyay5t34qyrs7AFy2
	9ryF9ryfGF4jvrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwa9cUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gwL02sQ48zLPgAA3b
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPCM video driver initializes both the VCD register block and the
optional ECE block with devm_regmap_init_mmio(). Select REGMAP_MMIO to
make the backend available to both paths.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 46c15a4ff1f4 ("media: nuvoton: Add driver for NPCM video capture and encoding engine")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Rebase on the media fixes branch.
Previous version: https://lore.kernel.org/r/20261130133733.86797-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/media/platform/nuvoton/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nuvoton/Kconfig b/drivers/media/platform/nuvoton/Kconfig
index 40b36d1be8dc3d36c23f6645227be60bd707dda2..490e9d5515baec25fd76713560ccd0983bb4e264 100644
--- a/drivers/media/platform/nuvoton/Kconfig
+++ b/drivers/media/platform/nuvoton/Kconfig
@@ -7,6 +7,7 @@ config VIDEO_NPCM_VCD_ECE
 	depends on V4L_PLATFORM_DRIVERS && VIDEO_DEV
 	depends on ARCH_NPCM || COMPILE_TEST
 	select VIDEOBUF2_DMA_CONTIG
+	select REGMAP_MMIO
 	help
 	  Support for the Video Capture/Differentiation Engine (VCD) and
 	  Encoding Compression Engine (ECE) present on Nuvoton NPCM SoCs.

base-commit: 37760be5a04b538bbd25099000e37d3208c27efe


