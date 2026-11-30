Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C4F606A31A
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 22:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UbsDeOeJ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdfXv5PKWz3bSy;
	Tue, 01 Dec 2026 09:57:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796046029;
	cv=none; b=br1pxjMhC0VUpjeiyaY8kjPpRu+wyjdl8c6bRyi5p6gQx4iHD0XGRWXB/e8zQdqcGARl6DmpHxS5BVkPvNDL65HHLSudA0kV1y1mIXlk8bVsTnB05V2KizioqqNFAekUtTCj536xh7CaOPndtBtBtWLWa0TdRHkRHdTe7p4sKaG//7MspG2Xgn6pcgCAC5at7c8f3E1lq5ZmuitjSciL22vH097o7DZPOl62ua+DdHxcHzwbpu5LtxgcJEJGR9Vc/OimdgnY0+sBc5/FEqwiTWGjgLRaGabHmgLMRxdLhzB3pixpaG/oT2mMR3e3RQ7dzzpSGbQdXjEzMr8HDFT3rA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796046029; c=relaxed/relaxed;
	bh=IDJNjyreawOb/QOVewntdUhcnFO2qIPvt9ll/bleZis=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=jsBAqztOcSgUUP8VpAb/uXAJu1pH510lJSUwBm5l3rvvbuL+hrbCMKe2TTumeJR3D00/FPMs+mKdQKVgJS7cRh5DAANw/cv9bg9bES7lLRF41HNMdCFbinIhtN2rtdUBfzLu605j31FrymG/r9a6NE0jq+5euFYgW2cYPRY2crgRCLYQ2/Gz4638EVbXE2N1rR9ndPL5GsJA8j3MlicEkSAPO9mpkTJxTDcqB0aShIFIMX27JYUlCLrgXUylEJT7Fda77y0sz4rlbrh7nqmeYHQfAAEc8XuXh0J7aXTOOoVLJdRF/thOtV/e7dAHq0q/82MOjsHlOx7SfCNCm73zVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UbsDeOeJ; dkim-atps=neutral; spf=pass (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UbsDeOeJ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=220.197.31.4; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 145 seconds by postgrey-1.37 at boromir; Tue, 01 Dec 2026 00:40:26 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdQBf5nbPz2xjP
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 00:40:23 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ID
	JNjyreawOb/QOVewntdUhcnFO2qIPvt9ll/bleZis=; b=UbsDeOeJSRMGXrfbML
	xYprmfLLU5ITeksVGAzhHcn6/P+t9xtvc6Q1TXAL2a+3+3pEGJR+jnKxTi8v38/Z
	JeUSMUHCuhyx+AEBR0X204KG/5BqdRX/NmFKHW//rOR34C5oTo8tl2qXIzrafNkx
	SZIOk2EhgqojITvlmWWoOxInQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wC3E2wffA1rYssoLg--.19777S2;
	Mon, 30 Nov 2026 21:37:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: kwliu@nuvoton.com
Cc: kflin@nuvoton.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: nuvoton: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:37:33 +0800
Message-ID: <20261130133733.86797-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wC3E2wffA1rYssoLg--.19777S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFy5ZFy8tr1xCF4fuF1fXrb_yoW8JFyDpF
	W5Ka4xAFyxGa1jya1UJa4xuFW5Aws3XrW7Wr129w409as3AFW293yjyay5t34DArnrJa4a
	g3sY93WfAF4YvFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRmZX5UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QBFDmsNfCDIkQAA3F
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPCM video driver creates MMIO regmaps for both its VCD and ECE
register blocks, but VIDEO_NPCM_VCD_ECE does not select REGMAP_MMIO.
The driver can therefore be enabled without the required backend and
fail to build.

Select REGMAP_MMIO to provide the backend for both initialization
paths.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 46c15a4ff1f4 ("media: nuvoton: Add driver for NPCM video capture and encoding engine")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/platform/nuvoton/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/nuvoton/Kconfig b/drivers/media/platform/nuvoton/Kconfig
index 40b36d1..490e9d5 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


