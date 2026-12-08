Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19B4606A69B
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkS6V4DHpz2yhb;
	Wed, 09 Dec 2026 05:24:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::436"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754256;
	cv=none; b=FK02zY3WaQaARRVEXsvxZodOmOSJtSNtUSaIRGacIyIpVw6Tpg9O+BUdvwEZJ9KsC14nOQxhjl9wYwi3x86Ei8O42S8bG1U7u0ST4Lb5RkainUJ2DzBDsSWJFEBos4ASkK3wqFnCaUhhCeCGUhWFW5iltKBcxdGOCbT4Z5c5m3LFFWnc95m/ecQjkmAUoR2rthy9ReZJdHKGdvA+MFZSwXJT3HlqojLyDerNkfUkW2gvHo1voE9SfpgizHg6dRXB69Ec5eX32FusevCKLdlRlsCVV/GOUeDgEfYQBTMfjXzXuMP7uJrH3icAAmfw2m04uub+pXqLJaK+gVhRI4JDkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754256; c=relaxed/relaxed;
	bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hupdXFZZlZYd/j1sme3JpPITlkEV3lNhW3oNvfeGBEsgS8AYF6ogjH6Ag1R1M/JiWt24n/i9HVFIwvMnQqX72AMQab1NcEJxMy5KNDSAJ//roHGoaJliN4xYDCw9czn7as4s2jVyGvr1ktjNohTXstsDe9r/BZBk1qzpt/X5lvgbaoL/gYrkJaRmZyOXlBhJKXVylcua7/7iLvfiYZcqSGYbVPtJywS5tl3UmDLe56PAoPOHotA3/k9N3WplmJ9NPeykVu/7of3R3/X+JkRxmVnrRMlJAdJYErFN9qYJO9sgrDZIlHd6JWjm3VW6TcP+g4Tw2PKWMGGiqWU5fQ33aQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ffx6CGj2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::436; helo=mail-pf1-x436.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com [IPv6:2607:f8b0:4864:20::436])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4fqWz2yS6
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:09 +1100 (AEDT)
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so74489b3a.0
        for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=ffx6CGj2IHuOcdQmNH+DtWukHWhaoBTCivJvICNzLhljSIdGDhB48T3I1CsZUWEiy8
         XBouiOW8utziuKiUIWu6OP982V2L1MbvurGoBPdPwA8FkfovBQRFHCpTmqYTBGb2lLJr
         z8VrNVWOoPck31L5TyvzfGooW4ZgMDj6guLmhZSy5YRHWIuYK1ihdzXXHxgnD8Jk9GZd
         YdfUpkAAr6W8oXqCFAdeTqY8OMIE5ul/25njym/q+UGdQjPDXprXLJOxv71Hs0PugDNJ
         QVDgpVnixkQsL5eOnTDcIxvrCt25xdOxfW5PTd8ZPq6/yB+ANSh5TtfxlxrrS4TXeqxh
         Xgqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QzWJ4aPzK0xCRKASwRVLHtzfSFXf3yuvT5PLnLvyyFg=;
        b=IbB8PWLdTXxjFpWQIH5YTRh9MatH0d0dbUztswdXrBWt+LI5JzSXHqPjZlAGm583bq
         MtLc+NdSQFJ1U3I6ENx/B/GyvvyIeJcaLzhIedMWqe509lRQB0hVbnAfqLVZLrFaRtA1
         jpChTOq1LH1RfsuPB9RouF6RmYaU97EfytGHGnTi1+MNL6fRPshozdQ0vr/JaPciHZoZ
         XrWlhbH1yVrJeEEWHU0TpEKxBLVMUb5h4iXWzuwAjyAVATXC8KUwAoaZqsD5bZsSvbrN
         4RXzfUmM/YlygdIAzQKaDwk60M1X3LMJlkKxEB7CmGoCbRcZLg50/U2McwQ93A4aCCZy
         If1A==
X-Forwarded-Encrypted: i=1; AL+hErFOAz/R2gSReGC8DFxHQCNSt22H525GDHN9iiDliXO953NWLPoeeXEvdWD48iEDEuwCNeHV0XbK@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8O+slHL8OtvTgoX/zbzag//DpqjNVFUSKCoVR3Wlxs0v5N255e
	0dJepSJcD9Is4KcuMJCHzSe9wt94TNlb8lp64wyVm6GWAMf3qA0NLsxIQ6jTtSp56sI=
X-Gm-Gg: AZFdTZd1goOMbamXYmzNxPkByIXMEAN8aaluyTkAAz3Gq19zx1MEX8scf3XQ9nArY4/
	OMN6LkdK7/E2VZCEGl54p7fcYVwfuvh4CU5GVLP0h6LOOX7l1s43253S7cX1E0KHXhJY85uI19c
	dwRtqWt2piOz6iQIh8oYaibIMMBkJexowFyc9NvYRKstpaEZXL+oI3N3jd8D3SCQ4c2RP2hEKU8
	sXBvbjDEa/VM9jwGXXjTcvUU07y3rezNGBERVbgCqSJ/w2Ur65aA2AuSv6hDIGE8u5wJQnkvG5A
	sruf4GgCBJHBYG0jCDT65wcnw31N7RkbOpiQHIAFUahXUdtomIAd06wtBQL4UPkh+NZbGE0Oyf2
	i+Z55fQfFnMkfpRw2Z2qTmdJXSczLIasZm1iHszybK5dKgiFUpMGEnEjcHaQHoWIEEHBYWzuu0p
	PILXXkzPqbkWSC96U5TOmqnvbr6zNLO84kaLmdwF4XhKbmq2a7FbWbwJWtW5YqK7nRhD/vuG0mq
	m7Ul4hNK6zA/YfVo0aw61Kup5ux2xkdBrTfBMBnQ/SGdKc0V+eTfFeffhyDfgkcaPtPfjqE2n3p
	OKrZFdsJO0grRFRcWJGKuiDT0x82C/+Ud3J6HLipoXAHCEC01/deXmbtyM4z3bEb0tl7VQ88N5L
	sQ96LAWVTe4bAuQ==
X-Received: by 2002:a05:6a00:2e91:b0:89f:37a0:b2cb with SMTP id d2e1a72fcca58-8e5004a08e5mr401287b3a.49.1796754247559;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 1/5] ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
Date: Tue,  8 Dec 2026 18:24:00 +0000
Message-ID: <06c75c6fad17eec3b6b1322ebcd2fc0b72234d09.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both kcs_bmc_npcm7xx and kcs_bmc_aspeed request their shared IRQ before
calling kcs_bmc_add_device(), which currently initializes kcs_bmc->lock
and kcs_bmc->client. A shared interrupt arriving in that window enters
kcs_bmc_handle_event() against an uninitialized spinlock, while moving
kcs_bmc_add_device() ahead of IRQ setup instead exposes client chardevs
before the IRQ is ready.

Extract kcs_bmc_init_device() to initialize kcs_bmc->lock and clear
kcs_bmc->client once before requesting IRQs in both device drivers.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c         | 10 +++++++---
 drivers/char/ipmi/kcs_bmc_aspeed.c  |  1 +
 drivers/char/ipmi/kcs_bmc_device.h  |  1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c |  1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index 8b1161d51..c821b1979 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -101,15 +101,19 @@ void kcs_bmc_disable_device(struct kcs_bmc_device *kcs_bmc, struct kcs_bmc_clien
 }
 EXPORT_SYMBOL(kcs_bmc_disable_device);
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc)
+{
+	spin_lock_init(&kcs_bmc->lock);
+	kcs_bmc->client = NULL;
+}
+EXPORT_SYMBOL(kcs_bmc_init_device);
+
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
 	int error = 0;
 	int rc;
 
-	spin_lock_init(&kcs_bmc->lock);
-	kcs_bmc->client = NULL;
-
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index c99e6ac64..5c1ce4eec 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -595,6 +595,7 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->channel = channel;
 	kcs_bmc->ioreg = ast_kcs_bmc_ioregs[channel - 1];
 	kcs_bmc->ops = &aspeed_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	priv->map = syscon_node_to_regmap(pdev->dev.parent->of_node);
 	if (IS_ERR(priv->map)) {
diff --git a/drivers/char/ipmi/kcs_bmc_device.h b/drivers/char/ipmi/kcs_bmc_device.h
index 17c572f25..f4f0d92a8 100644
--- a/drivers/char/ipmi/kcs_bmc_device.h
+++ b/drivers/char/ipmi/kcs_bmc_device.h
@@ -15,6 +15,7 @@ struct kcs_bmc_device_ops {
 	void (*io_updateb)(struct kcs_bmc_device *kcs_bmc, u32 reg, u8 mask, u8 b);
 };
 
+void kcs_bmc_init_device(struct kcs_bmc_device *kcs_bmc);
 irqreturn_t kcs_bmc_handle_event(struct kcs_bmc_device *kcs_bmc);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc);
 void kcs_bmc_remove_device(struct kcs_bmc_device *kcs_bmc);
diff --git a/drivers/char/ipmi/kcs_bmc_npcm7xx.c b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
index 75c2efd91..7f8c8b09f 100644
--- a/drivers/char/ipmi/kcs_bmc_npcm7xx.c
+++ b/drivers/char/ipmi/kcs_bmc_npcm7xx.c
@@ -195,6 +195,7 @@ static int npcm7xx_kcs_probe(struct platform_device *pdev)
 	kcs_bmc->ioreg.odr = priv->reg->dob;
 	kcs_bmc->ioreg.str = priv->reg->sts;
 	kcs_bmc->ops = &npcm7xx_kcs_ops;
+	kcs_bmc_init_device(kcs_bmc);
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.56.1.987.g2ec0ab4260-goog


