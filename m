Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F4D606A31A
	for <openbmc@archiver.kernel.org>; Sun, 20 Dec 2026 10:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E9qNyyUH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsdPC0xtPz2yr0;
	Sun, 20 Dec 2026 21:46:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797763614;
	cv=none; b=WcwdHK2zg1qtntfhw+ri2opeHtxehVleGavjMYv8hL2xxNMGJBEqTYqB7TsD+XS4t7GN8xhMHSTk6oD/etpoG3e263JjZ+xzwM8f5p3ViTsHa3m3n7Xh2ZVixbGbTOwa+2UmwGqie19fRSvrBOxtfmVMbkYY4J8+lnBXH6rpXGqQNOQm4JNXVXoEYRLhR0fmDsu72TKSPBQaJd+/+sssDIlKSAc4K1ycB4Wbs5C8JoLNTb1p9kNPFMl/FmefmG+tWk2vXDb89hIenTvoVs6fexbuDgOeBievO6G57uxbewuqID3knSUZoYMRxGcU6k5LgIBYuP3biqHRNAzHh6aWJg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797763614; c=relaxed/relaxed;
	bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=eB0s0RJdl2OaNHMaSczIRp2ksbnGRWGRANamngd9VpOTUEeBKxx2yhx5wOsn3in0+/jNQQloTbWlR5FCP5NegCwPmpHBG6unQeZSVECGAFth5qpXuCzkL6gZmHvzLphIFyN0g/YhGnqv9Tg1RDFEqpnNAWeDsh24h8Rs1WnO/fY5XlVnNfPBNSotHnBmwfAlSk3NdPrgg5lswrqyozrgsgOPgavQQIFoQrQuwjpr2ZCqakJh3r/3YlUpcfuXVKbU6LnLhnDVSJQWvhkxW+vYeaJv7xHTEjG82vaBJtKuaEOcjigmLLEBTVFrgc3oOWyhnPZR8UkxCaJcU48DxBdCfQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E9qNyyUH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=E9qNyyUH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42a; helo=mail-pf1-x42a.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42a.google.com (mail-pf1-x42a.google.com [IPv6:2607:f8b0:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jsdP92Y4Cz2yb9
	for <openbmc@lists.ozlabs.org>; Sun, 20 Dec 2026 21:46:52 +1100 (AEDT)
Received: by mail-pf1-x42a.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2237208b3a.3
        for <openbmc@lists.ozlabs.org>; Sun, 20 Dec 2026 02:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797763609; x=1798368409; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=E9qNyyUHEyd8APQJn74CLg+o7L43pHK7iffPW2bIcggTWsyDQ4e4BO/Or8PJCF1dFK
         ZdemYUcM2z0WjVFv6CDHhwVi8jmbnQye/3vdWVVqx1W+Z5AeloEQoysrly40ocYe/X0N
         Rm31ckri0Y8YT3IXWYVpE+8rv3ivNOYJwKzLg/AuerGMxiRQ7dLUc6Fot2H999ZLeQVb
         3hgerDn89vsC5YPK3IbiMyIvjYuBFHgocdau3O8FTkyZ7r0PHrqHwv8bNj+eSeP0xQLl
         7k9iqHObJNwZXbTrMd6TFz4iSgUvy6hYs68CGPDpvrLFBCuQa7QC9I0ADgYDh3jYk+se
         Lb/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797763609; x=1798368409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KX1C2pKfcfgYOh7ES5ai3oruS7HEBC+AuWRENTbqLwM=;
        b=QqOcgKuK84Yz6jfC+E4QX3Ixwjvpl2/oGdLvcSpGQ1eTzI3BDOkHb6hs+lVKftVOvj
         GilqjpSOyM41vPtHweseHuLhYwilYHTdaEbXpISu0H7vn0E7c+KMhCml6LTjqfSGIypR
         9PsUcgpFXXmuNGR63R9UYhSk4FpWESUC2y4twza6LoTIWmWEBaX967RcIG/DKN9v+zOl
         xKvFRVoPNyOK79BzAoG2Z86oB88Zef7l7fzuamDRTNKwLvM+lP5i1s9h1sw3rQYwYwke
         fLVTN+dIMFBGpGmpsxQZoith7cz6bCQkoxGUFjUYnCTV0FTog5BgikdzY1rrTnKL4ohL
         fOPw==
X-Forwarded-Encrypted: i=1; AL+hErFQHhkmG9gRmvwJPVPvufEEyWaJml+BcXQz1DfgpaEXvbcG77FyZ3aPgDQ4A11tJSPidNU8HOUK@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFhCZK0udy7S/xpoUOTwnRj1hJdMat4vOskVGPBY3Gki2BkaFzJ
	p7L6dUNhmuo20n+dVcDLH2Wo0pLmOKsCrrTxc1On9VlAnsrBWkaZZix9E0F9JLOwCy4=
X-Gm-Gg: AZFdTZc+e94g7oEcYEp27l1reEBPoGB3cXQN4JZg41Hz/YSEAshA+IRnUxFvIumzMoU
	QHUhfEbuYSN6grVBpV5oJpDZWN1UC6vrER5i5OrsUCvfkSRf+QfK1MYqx0jW56N5EC7Bwc/2gUZ
	kzlDV1n8//Ld7ztFxrYdxGPSlETA6REP0QgValFUv4kSjSxV+YalGS/se7Iq5pKfzk0qho7wAWu
	l0p33KMCsyGFlPAxCR832Q2UzhdjzRlD4iiYGDux4egeXnIh1uGTEGYbAhitxnxv9FEeL2ZosEE
	ypO5UR63XkG0d+cpdkmU1mPoJS9xSjr5J6weglZoyylnFLaiaUw6eBfsCDqZ3HGzmvpPikqeB2v
	lZOCIl1oMJLZKipxR8ziLAl+qOVsc9Yzp9/hIWMi+iWddOZ2nvBcKy7jhChIk4x8vp62vq9H+Mp
	s55QKGIEqahcwGjtcgWIwIPbE5C3BUxGDwRlT2n451IzXG/FQfgdf641lrlUp/uOz2nthawNaIq
	2RznFA3E8BHAGA+YXllREL3Xzhgub+iJmh7lopwhwOZ1niHD2aFlIc7jEOqRu2UYbH32ukbnHDn
	hKSt4E+Tl5SE8zGOql6/+hTf2ctWYrtaBchx8RrsyzN0945EiQLyrInaXaqR6BfYaFredSCWCmx
	QDlYb8jdi/01Ebf3M3qCz8u6HhDVe8+lM54s=
X-Received: by 2002:a17:90b:39b0:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3b9ba831b22mr2768948a91.22.1797763609198;
        Sun, 20 Dec 2026 02:46:49 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bad5sm2897962b3a.33.2026.12.20.02.46.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:46:48 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: npcm7xx: clear pending GPIO events during init
Date: Sun, 20 Dec 2026 10:46:47 +0000
Message-ID: <20261220104647.883975-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A GPIO bank may retain pending event status and event enables across
warm resets or when the bootloader does not clear the GPIO event
registers. If probe leaves that state in place, the chained IRQ
handler can see spurious events as soon as the irqchip is registered.

Mirror commit cd39cce4cfd4 ("pinctrl: npcm8xx: clear pending GPIO
events during init") by disabling event generation and clearing EVST
for each NPCM7xx GPIO bank before registering it with gpiolib so the
driver starts from a known state.

Fixes: 3b588e43ee5c ("pinctrl: nuvoton: add NPCM7xx pinctrl and GPIO driver")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
index c5bdc8faa865c..15d6606afe732 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-npcm7xx.c
@@ -1860,6 +1860,10 @@ static int npcm7xx_gpio_of(struct npcm7xx_pinctrl *pctrl)
 			dev_err(dev, "No IRQ for GPIO bank %u\n", id);
 			return -EINVAL;
 		}
+
+		iowrite32(0, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVEN);
+		iowrite32(0xffffffff, pctrl->gpio_bank[id].base + NPCM7XX_GP_N_EVST);
+
 		pctrl->gpio_bank[id].irq = ret;
 		pctrl->gpio_bank[id].irqbase = id * NPCM7XX_GPIO_PER_BANK;
 		pctrl->gpio_bank[id].pinctrl_id = args.args[0];
-- 
2.98.0.rc2.307.g244b56dba8-goog


