Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9623D606A682
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkS6W1vKTz2ylp;
	Wed, 09 Dec 2026 05:24:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754257;
	cv=none; b=mk9lV/YUwrL3z+0CG1cCfVi09L7Asj4hj87sZZy0xS2jF+B0+47x5kyefxg0AFXNgXN5i2laEyyfhoPgvROubR3pLP62m53CmgD3ZNBDxprUC7LqmOOINpkPQgmA0qLLC071omA0eO2QsDzqLfRHyXiar+i9+IqLIsDuAyFHo+OZIo2lIbteRoqmEDQQqgo9rCjoMK2lvFwuuqr9uRRAnifARka2WrVULrUNzSG8n8d+Vl0zqhly+8leWOiDZLil85Av059wo9VwgAP5Dkjd9FM0cVI5+H/4RyCLMX1kr6fzB51yKv4cprdGeMsUT2k3X8IKniNOCkPUOo8efU7u0A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754257; c=relaxed/relaxed;
	bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=S6esmUqSkgHIxYWFK2lgrNz6eli7h7kZ7A/lzznqc17uian0gCO/NOLkNZygVLe9+TwrIaZ7+2KD5c22p4B/S1Mq423s7zS0ZiRJ8GiTm+Q6EZR2zkjm8B4x0ZfjWwoT2TtTLhy702jcQIueYDgPG/GHlTflZbu3ViJyoV+tBRLaIzOhRbLCi1ka3vU83NYWesuXTyyHsnT7LAo0hNH3CXTY/nOl/7FEdIinQHe3tz6EP7s4xU44NqBzNAk3lVcF36ns0TrXuYqdvpGV+odzdm8wJOn33qhutmskQYssKF3q/mOqVXB9Qm1gc04Z3S8pg86WELe0CNvlZrmuQmH5Fw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k3ID50wW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com [IPv6:2607:f8b0:4864:20::42e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6M1MY9z2yVZ
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:10 +1100 (AEDT)
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8b2382bf051so79609b3a.3
        for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754249; x=1797359049; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=k3ID50wWOUPtxXFG3iJJx8IzwNPFXOZ7ZQIzx59hZqusYVsoPlpDdljGgq9tAkmqbS
         uWcATVge4aVjV35GHNg5+NXkj4j4pq2KaV5EX43N3QCgQcpmE4zjESU5J+Iq3elP3hUp
         0tWHaSManemVAXiK+LAWQftugj0/iHSD7L7FLwmHXS9qJTjvXwIEh/mj2KzDxdEsoEMq
         I++qzbgsyQd3BeQUQS1EOlZkCY9BKQV8a4WLab9OHEwMGJN3NeRSui7JHtDZ+SNTFNjQ
         QdvVl5GMM93J1/SRWHloQ5JF6cofunY/EaQY5t2jpVCqlHglsZYKukTDwCBwD5C3Lx0A
         1thA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754249; x=1797359049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5H31Yukye/ZS9YlGqxzzzCvB3X9ibxb2GhIeLCs100=;
        b=QxD4kozQF3bXAq9eqg3oBAiGLrQLLZCUEinMxDlczL+6BFwCKqEjUyUK2Na6Zgi/41
         NBDjiQ67/K3HBPWi0xitfktkGCrFrOYhlmlvrp5xxh16cVOG+uiOCmF3eP/HQJBFiN4r
         EqhgA2K1R54bAK1CVD1Ena+GV0etMpxLwXLhSbwWKPEvJouKX/rM5rfwSAoSH4s2coZz
         Rg1mAuybPQEsJToWdB9Q3L2z9wjfFrW3ab8IWYapAU3X4qLXj9FJQgQIsl90CxeztCU2
         Wg8apBIOwHTu9YYmN/kRQ1oItmRZJ+5o8l6gF+4b53/Ef8EtKRGRhROjTKF9Of+1reVO
         NnRA==
X-Forwarded-Encrypted: i=1; AL+hErHcw7yL4HNDwz0zBBwe0zWejgu+phOSoxYci4w1eFg5c2uy+0/NOOql9gBkHT68RCHqwEbuaW4A@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/xTYm1ptH+VBYZnJiRNpq6ex74ljgigNaTa9+2pj+XTb5X6V1I
	I8IXoRaf4b4hPYeX0P1BXz9bzauTVmkt/OKHVSj5TpDgyuN9s8M15RD6eeMjHTtiQog=
X-Gm-Gg: AZFdTZcd/spe+FrYqFtSvdUf1NvHtbduc7QyZe5Uqv/ja2dHqNMTHQYfNIlDlVu8gO6
	q8rlgZsSQmsbphBq6ULBIWwSJHMrlVRAQtSz+TMcwKG0U2BSjW+OU7JxjMMuwyo0VeOV1H59ab3
	xcwkMcUPBx+EaKWu+50IUWC0V0plQGn+T8FBONEVfDw87djJgUTLgKlsfWD+22UnB4OS0yXmu0F
	877jiwWvpMCqG41/96zJj2ptfKiEix10JBXgbqBTWDe6Zx590oTViP+L00ieSmLZYQ/NU06B/xF
	M2qEC3TvsEIeIjNoCCbWKTlwxhuEomhXcKIIKEEWO9NVMabAn+h8B/MJ9Zc4iq7ZGMZ+giOLuG5
	x+jEuA2gNdL/pSlaPWZYONR6y6n8rQQOtjE1/7WyTBU+TjnqO8WdcvTOgQRCCx1krFwbYBxNvk2
	RY/18sERH307QwG3PGXK5fabx+dzdqGdEyDLbYg720tbp7njFygptO30CPSbi8RjrQEVJs75Dsz
	lwwGcGNXZUlWKLEETknGZQAyGwOabzQUaqsElDvTJEQGHTwGX30fXs5uZ7xvLfI676Diw/TXRPU
	OVgdy6zHETFfhUfqs+3IcKNBPKUAULDxBI+DYo5++7hosEjCRyaBeZKej9uauVt8IZNq0pwQ931
	QgaPWjO+JwXoWzB6Yuf2/BYFHMZC/T91aTGM=
X-Received: by 2002:a05:6a00:1304:b0:8e2:eb33:2640 with SMTP id d2e1a72fcca58-8e4ff9ca619mr389511b3a.24.1796754248818;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 3/5] ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe failure
Date: Tue,  8 Dec 2026 18:24:02 +0000
Message-ID: <6235a845b51a6ad99609c984d362dccc5da8822d.1796754196.git.william@wkennington.com>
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

aspeed_kcs_probe() currently requests the shared downstream IRQ before
configuring the upstream IRQ and masking IBF/OBE interrupts. It also
returns without disabling the channel, masking interrupts, freeing the
IRQ, or stopping priv->obe.timer when kcs_bmc_add_device() fails, which
can leave the channel enabled or the OBE polling timer racing with
devres teardown.

Configure the upstream IRQ and mask IBF/OBE before requesting the
downstream IRQ, and share a teardown helper between the
kcs_bmc_add_device() error path and aspeed_kcs_remove() to disable the
channel, mask interrupts, release the shared IRQ, and synchronously
delete priv->obe.timer.

Fixes: 28651e6c4237 ("ipmi: kcs_bmc: Allow clients to control KCS IRQ state")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_aspeed.c | 42 ++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_aspeed.c b/drivers/char/ipmi/kcs_bmc_aspeed.c
index 5c1ce4eec..a1ce4c15e 100644
--- a/drivers/char/ipmi/kcs_bmc_aspeed.c
+++ b/drivers/char/ipmi/kcs_bmc_aspeed.c
@@ -114,6 +114,7 @@ struct aspeed_kcs_bmc {
 	struct kcs_bmc_device kcs_bmc;
 
 	struct regmap *map;
+	int irq;
 
 	struct {
 		enum aspeed_kcs_irq_mode mode;
@@ -476,6 +477,7 @@ static irqreturn_t aspeed_kcs_irq(int irq, void *arg)
 static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 			struct platform_device *pdev)
 {
+	struct aspeed_kcs_bmc *priv = to_aspeed_kcs_bmc(kcs_bmc);
 	struct device *dev = &pdev->dev;
 	int irq;
 
@@ -483,10 +485,28 @@ static int aspeed_kcs_config_downstream_irq(struct kcs_bmc_device *kcs_bmc,
 	if (irq < 0)
 		return irq;
 
+	priv->irq = irq;
 	return devm_request_irq(dev, irq, aspeed_kcs_irq, IRQF_SHARED,
 				dev_name(dev), kcs_bmc);
 }
 
+static void aspeed_kcs_teardown(struct aspeed_kcs_bmc *priv,
+				struct platform_device *pdev)
+{
+	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
+
+	aspeed_kcs_enable_channel(kcs_bmc, false);
+	aspeed_kcs_irq_mask_update(kcs_bmc,
+				   (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+	devm_free_irq(&pdev->dev, priv->irq, kcs_bmc);
+
+	/* Make sure it's proper dead */
+	spin_lock_irq(&priv->obe.lock);
+	priv->obe.remove = true;
+	spin_unlock_irq(&priv->obe.lock);
+	timer_delete_sync(&priv->obe.timer);
+}
+
 static const struct kcs_ioreg ast_kcs_bmc_ioregs[KCS_CHANNEL_MAX] = {
 	{ .idr = LPC_IDR1, .odr = LPC_ODR1, .str = LPC_STR1 },
 	{ .idr = LPC_IDR2, .odr = LPC_ODR2, .str = LPC_STR2 },
@@ -611,11 +631,6 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	if (rc)
 		return rc;
 
-	/* Host to BMC IRQ */
-	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
-	if (rc)
-		return rc;
-
 	/* BMC to Host IRQ */
 	if (have_upstream_irq) {
 		rc = aspeed_kcs_config_upstream_irq(priv, upstream_irq[0], upstream_irq[1]);
@@ -628,11 +643,18 @@ static int aspeed_kcs_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, priv);
 
 	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
+
+	/* Host to BMC IRQ */
+	rc = aspeed_kcs_config_downstream_irq(kcs_bmc, pdev);
+	if (rc)
+		return rc;
+
 	aspeed_kcs_enable_channel(kcs_bmc, true);
 
 	rc = kcs_bmc_add_device(&priv->kcs_bmc);
 	if (rc) {
 		dev_warn(&pdev->dev, "Failed to register channel %d: %d\n", kcs_bmc->channel, rc);
+		aspeed_kcs_teardown(priv, pdev);
 		return rc;
 	}
 
@@ -648,15 +670,7 @@ static void aspeed_kcs_remove(struct platform_device *pdev)
 	struct kcs_bmc_device *kcs_bmc = &priv->kcs_bmc;
 
 	kcs_bmc_remove_device(kcs_bmc);
-
-	aspeed_kcs_enable_channel(kcs_bmc, false);
-	aspeed_kcs_irq_mask_update(kcs_bmc, (KCS_BMC_EVENT_TYPE_IBF | KCS_BMC_EVENT_TYPE_OBE), 0);
-
-	/* Make sure it's proper dead */
-	spin_lock_irq(&priv->obe.lock);
-	priv->obe.remove = true;
-	spin_unlock_irq(&priv->obe.lock);
-	timer_delete_sync(&priv->obe.timer);
+	aspeed_kcs_teardown(priv, pdev);
 }
 
 static const struct of_device_id ast_kcs_bmc_match[] = {
-- 
2.56.1.987.g2ec0ab4260-goog


