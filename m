Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427C8606A31A
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 22:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k53aD6ao
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdfXr0wr5z2yqx;
	Tue, 01 Dec 2026 09:57:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796045863;
	cv=none; b=Sm6CsBfhFtlrrNZWGJEy2gcBZW6lOXSENPrYJM++s6T6cZUaTBhYYghEEgMsalbctCVOaeESNOOVuqw/Jz6S+KJ8/MtIUM0EaeLWIQnsWtxHa/8YMZJnHuqXnOz4JesU/K0FgSscMF2koigZdnW5ModmmJOlbSXyXe7W1D0WRy6lgfRLztWaenWrBFurD+3s3k1U5/TVKC30Y6R0fDBpuQJZ40gPqhQdKaos5Th3v9ONNarpqJVI2G1F2IzwQAb1Vwg0xc/05cONfn5jD8l2qgr4nqJNCsv2rke4J5WAx5e10TyON4evwWn7wEV2ODETXHlR80aDGZaYUSIHF/F/MA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796045863; c=relaxed/relaxed;
	bh=j0aX29xX1PQyqZBB71phKjVBS1n6ZhjtnP+Jgb+gi7A=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ly58HVz6UVJBrGzUUnSn60Tjxu54DUfA04iwrNhM3+f7ZJmOPF2K+GPe6Y/pLtYWNuYyyMJhGLzLkBzq/3rdEdY8G/NUSc9U4ncsIkQBz2xiuQ7AV2hiJ0szZ8e25XiExgTlCzhQ1NCr9yOZOPTN8LeOFK3wL28uQSp4Ygize3PE9LJQQ1Db62Q+AJHx6d7HN5oKI72GlNaRUVjaipB8Irw+eyNuoL1o/X11PAKlZIj27OWZdqxvQYbTk7A5xQaF3W0gVYYJQepiawErXwc13VqDEZLYCF4N0orAFDbpNlnupKfJbsSzOhhDAdKxI/2q5IMyaFuyA7nZtsitsDbf5w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k53aD6ao; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k53aD6ao;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdQ7Q13Hhz2xlh
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 00:37:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=j0
	aX29xX1PQyqZBB71phKjVBS1n6ZhjtnP+Jgb+gi7A=; b=k53aD6ao4032p4DTxB
	Yk52E/dXDZYk3asK7ASFPHEU6nO4tU4WZb00h0Sb4IrHwNBPq4w8oQ1vUU/mUIV0
	daXenGM43hfxuRuvovD1cF03XREeM4QkpxfJIpocnbxZFBojWh6lm/gFoQL6uhGU
	uCWIEX0GTjg8LyDcVisn2rADY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXX8_tew1rHTdrLA--.45525S2;
	Mon, 30 Nov 2026 21:36:46 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: broonie@kernel.org
Cc: andrew@codeconstruct.com.au,
	avifishman70@gmail.com,
	tmaimon77@gmail.com,
	tali.perry1@gmail.com,
	venture@google.com,
	yuenn@google.com,
	benjaminfair@google.com,
	linux-spi@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] spi: npcm-fiu: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:36:43 +0800
Message-ID: <20261130133643.86108-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wCXX8_tew1rHTdrLA--.45525S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr4DJF18Xr47XFW7KF48Zwb_yoWkuFX_ua
	9Ygr47Jan09rZFkFnFgF4fZryS9as8Wr1xA3Z5K3s3Zw1SvF9agws0kF9Yvw17GayUJF1q
	qwnYy3Wq9r13tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUgdjtUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g44AWsNe+6NNgAA3R
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

spi-npcm-fiu.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SPI_NPCM_FIU does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ace55c411b11 ("spi: npcm-fiu: add NPCM FIU controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/spi/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
index 49088e5..0e29ce6 100644
--- a/drivers/spi/Kconfig
+++ b/drivers/spi/Kconfig
@@ -804,6 +804,7 @@ config SPI_NPCM_FIU
 	tristate "Nuvoton NPCM FLASH Interface Unit"
 	depends on ARCH_NPCM || COMPILE_TEST
 	depends on OF && HAS_IOMEM
+	select REGMAP_MMIO
 	help
 	  This enables support for the Flash Interface Unit SPI controller
 	  in master mode.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


