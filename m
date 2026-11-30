Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2DA606A31A
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 22:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJOSLoip
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdfXr3gp4z30V2;
	Tue, 01 Dec 2026 09:57:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796045863;
	cv=none; b=BfyYiAx2F74uU++FzrFuvyh7BHtqvwsf+moSFU9AjAlqs2Wx8D7FhmgpjdLZ/pJnb99rh+s3hrZkjHrxngnLlrpG1zlbkZSitMd1QHQSx2rOHO8FQuEofIZlnS0A/vFWn6X00XMCo9IhzDoB4kctT7nFDlMuOQHFPJOf4bVAm747gS91jlbJSyCjhdpNGLn1ZolwRO9GbMhG1Sbu0tghv5FEVPT1WJ+jlzLwNdtq6yyTGqPY5Dkq+A4M8jqvEy1ngS6psfiK/dtxg4dbS2d3YzeGGC81Ti5GzLB2j7rFqPxWV1qJ+QLIGy/ffdvZcj+/VbITc09SYV7nrwUaoaRKyg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796045863; c=relaxed/relaxed;
	bh=llDggxype5KbLSiynB4bvtZrKcBazAKI83DSyFtSGKk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=STtli4VbdMqVvE6RGGU6tdCXGjxzAy5/FJovHRomG2t/jV4eqILjfFdNV/iiKMpTdqpfJTnaBuerPHmoW1g/llYvTO/TTM4CybOMrW1GBzBhKxPLGxtFtJjiQQuAIW5Ckt2HA3l3/gF8TXo0ueZbT8ZeFKWkijPtH6OJ3TWpd5XMHT8FT7B05o9BA/x+B3/7YypbGg9w9A7c2JcdAWFSmfuMuiA+X322YfneojB7H7sApC4bSGLXx4HQ9MZpzF+kiQynoS3C5tQs9FuX5Yu++D/84oLgoMmlAkbsy8ciiJmmk9O9qn/J0dKuR0wqx3tKK70t6isETjWaiIQ3SjUWOQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJOSLoip; dkim-atps=neutral; spf=pass (client-ip=117.135.210.3; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZJOSLoip;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.3; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 176 seconds by postgrey-1.37 at boromir; Tue, 01 Dec 2026 00:37:37 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdQ7P5njMz2xjP
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 00:37:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ll
	Dggxype5KbLSiynB4bvtZrKcBazAKI83DSyFtSGKk=; b=ZJOSLoip0JnZ5P1rVy
	WnWmQFYwE61+zdEFiNgHoXy+38S5tcT0UZl9ICG+hzGTpkryFDs1ri2oRqHTuZ4k
	edRm0odfQyye9N7//UgzlTNrshwh6Gp5Qh5asslpZ41xzxQvmEFwl3X2MEnKopkw
	TbhS/ZfJ5bs6oi9ZzDD/y4e4U=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3Xzszew1r2kVuMA--.59088S2;
	Mon, 30 Nov 2026 21:33:40 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: bp@alien8.de
Cc: tony.luck@intel.com,
	kflin@nuvoton.com,
	yschu@nuvoton.com,
	andrew@codeconstruct.com.au,
	avifishman70@gmail.com,
	tmaimon77@gmail.com,
	tali.perry1@gmail.com,
	venture@google.com,
	yuenn@google.com,
	benjaminfair@google.com,
	linux-edac@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] EDAC/npcm: Select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:33:37 +0800
Message-ID: <20261130133337.85474-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3Xzszew1r2kVuMA--.59088S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruw17CFykuF4UGF1UZw4fZrb_yoWkuFg_uF
	ZYqF47Ja1q9rWDCrnrXF4SvrWFkan5ur17JanFgwn3ZryfZFZ2qrs0kFWqqw17Gw4UGFn0
	q39YyrWxCw17JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUgdjtUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RQK0msNezSW6wAA31
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm_edac.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but EDAC_NPCM does not select REGMAP_MMIO.
The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: d244c610f1d9 ("EDAC/npcm: Add NPCM memory controller driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/edac/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
index 4c70729..7e6f17d 100644
--- a/drivers/edac/Kconfig
+++ b/drivers/edac/Kconfig
@@ -550,6 +550,7 @@ config EDAC_ZYNQMP
 config EDAC_NPCM
 	tristate "Nuvoton NPCM DDR Memory Controller"
 	depends on (ARCH_NPCM || COMPILE_TEST)
+	select REGMAP_MMIO
 	help
 	  Support for error detection and correction on the Nuvoton NPCM DDR
 	  memory controller.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


