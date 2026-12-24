Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DEB606A31A
	for <openbmc@archiver.kernel.org>; Sat, 26 Dec 2026 04:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jx8K14mn9z2yMn;
	Sat, 26 Dec 2026 15:10:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::534"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798112494;
	cv=none; b=JL8IUes0Y1Vtx0r+pBWGnW1k8z7Shpc64ObWU1wsJJ3eyvu3cR248HykGBAW7PNwZn5jz6jAueTaVylolmCIq3ZnG6sx5A87akvYFSTVlN7RBQfACtlIL7ya+Cb3uDCYxASw3Vbh9X/+j6+3n/bU3lEN+RkFzpw5QMSF5gWltlkrhFpspP2ILVYGixN/he8CTEeHWavBZ9gvLCSb831FuWGkyT/dI3JQkO4NLyh25HKYK7Sg9A2/hRklCh5M+1iHIs6WdBVGamLNEwq0Q2VdEkqmWEVV1vFApbqFM47iB787wuwd8AhofDvshBkmUhjYIqv3AhObXihqiiSVHCKT3w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798112494; c=relaxed/relaxed;
	bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
	h=Subject:From:To:Cc:Date:Message-ID; b=ZvYsums7Pdu8TsrdzVR2t1SnXA+EKD6to3OnxsTfymojAcT6eHnaqPPfb7x34QIA9UZOq/t9Vs0HcW95QoeFQCIzF6o5PNbZUYggunVuopaSzUMdJi4qC7k1rdkKj8EX80PGgu0qXtci6gHf5Qj7Fy2ZLjZiWDfAZEiwdXSPjsZ9U9im16s/G0Ad50z/6hwow4lPzJ76ymRhOU3TwX9XtqL68kGiSW0vc9nwVqzNfFXw8kpiASZ3VQUXcuk4NMFrufEyZ5QYF1lcbIge4SowFI5Lr6DwX5JzqozFVH+SOKbddW1ZSB92vDc1ZTJTkV+BUrQu1/DGwB4CRBSpSNp10g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7M4OaPN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::534; helo=mail-pg1-x534.google.com; envelope-from=alexguo1023@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x534.google.com (mail-pg1-x534.google.com [IPv6:2607:f8b0:4864:20::534])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jw6QP2541z2yjv
	for <openbmc@lists.ozlabs.org>; Thu, 24 Dec 2026 22:41:32 +1100 (AEDT)
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1308080a12.1
        for <openbmc@lists.ozlabs.org>; Thu, 24 Dec 2026 03:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112490; x=1798717290; darn=lists.ozlabs.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=w7M4OaPNoUSHkFirYfmXKevGYAERqTd/KtUBmiQB7dOIPTZ3vFJSD4OP/ghOsax9y6
         a1MXLUQ3dHJYxE9iH32GMXAtg0KpcQ+3HSvgBJwHHORn7OQGtK8alPTAulLAr9LwOuzJ
         lYOjXtzVk8iNBUhgEkil2gma2OSDEntg51iWsJIjzwUEfWFb63YogmKOlDFIi67baNOr
         lrYjJW9nBq1tldjvwxEeqUn785b/chU5JV39HSAazGmC5xG1EyOwHrCqySuW3WGAuKM+
         n6FdIuOI6VJFr+xbhLml4O6yOy/vzoxteWTtIrR+T1ID4twgHYgfVpBhnSvW78pdOXxA
         P1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112490; x=1798717290;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aEeHsg/ohPkLMWOqjojm+HG6b0gK+qjqtIomqXaxtN4=;
        b=OSn7/3Y1RGbyCNMs8YQGMXNKf/1wNxztSdMvs88kGz0+eUgCauIRFZzsazd+GrKAvU
         5p9PLEKTZ9YUPOvCxRTPEpyjlTZURSrdcokp0gVzmsELkvEesbLSqB/LJLnJ/+Dtq6Xi
         ng5sRUmmFjSCKD84o5fYrAoN7j3SikvD98YDsMjmCBl3E+I397B4bUWTyd6CNHCjlFxP
         TY6Idzzn7JlLmUN9s3ibEMBVRXNjodfpjd/4DKc4sHLvpVgh3E48b55TgKZTMFY8m6vG
         0g3BFq/1kcxP0//CX+vDNmAaVcYvO6Y1lnj+Y4grcaZzXm7+8imY78txi04sRQP/az/d
         9Jpg==
X-Forwarded-Encrypted: i=1; AL+hErE0WeeNmitCf7b67THlY8p1dBP0YGM7/sC6CkUw3Zgc43Dn84dlI6Bh15xA1JtfGH6of3xRioBU@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEqhrBUtDTQ3kNrkCH0RSRFNZw7DyBJ5ZE1PRrZOLr4LbeFCkdi
	FqrDtQcWHODofQ4XAawrFezO2N4g6no9+b5ibXI8qCX2d37xQjg9/eb3
X-Gm-Gg: AZFdTZeybmPm+QhZ/YNb+8gUeyZZu2lyy75qxDMuyYc4Ct2PxPVxf5UQk3pRYZden0m
	UVv0EwOwn9y/2ZMvYdg05WM1cs76hGYEUhMTh0VDl2oKGe+ShIs8ttwBQUfPMBqRb1rIKPrLnFx
	hHKHfeGGdCyGM8LUTJ4FX11WiRbEcM3doxsNtxDaATEDvavy+1/DcPOp4TH+8N92VXHQxGMDkxf
	QLZLGzxdlV1ivs6fbXiFig0Jpl/Pqrc+YJGh2pV3UzTjSNwmiRY8v7MAxtyySF0y4r7rEfzuyNX
	5MXR5Izy9p8g5l1HPnz37KzgwNgSe/Q3Fmr6Hsyw0TXVjXFR5thCt7KbaoSKEWInX5VVp7Swskf
	F2HK6BrN/HpfrHYugPX2bz8l2kGO5Ou+fjhnZMuD2CYvNxcFiC1dmZCtUmAnmPq/2fneBrf+/rP
	C7Zb3t6QrJ5A0o2i05ZGeWvVAhIikC9scgd3s0wwEa24mXbTj6K9hm+UkXRoOloseNfHRxcauv7
	8OlZ7hoRWU0zD0zu9tNGoRZaIpCgYKMvADYBATo9ZZAMsJu7owtjeg1cnvCWZd01VV//HbmISLb
	Yo5sVHlnOp7MJS8795ngrpBm1nyQ0I87EsT7Cb4uLBuXxHcsPbOD6JP7jiUobQ==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id 98e67ed59e1d1-3bbbb48d10fmr7318212a91.27.1798112489946;
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm10151791a91.2.2026.12.24.03.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:41:29 -0800 (PST)
Subject: [PATCH] pinctrl: aspeed: g5: Fix device node leak in
 aspeed_g5_acquire_regmap()
From: Alex Guo <alexguo1023@gmail.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
 Linus Walleij <linusw@kernel.org>, Joel Stanley <joel@jms.id.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, openbmc@lists.ozlabs.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:41:24 +0000
Message-ID: <179811248406.3895808.14618665885184965502@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

In the ASPEED_IP_LPC branch of aspeed_g5_acquire_regmap(), np is obtained
with of_parse_phandle(), which takes a reference on the node. When the
parent of np is not compatible with "aspeed,ast2500-lpc-v2", the function
returns -ENODEV without dropping that reference. The of_node_put() further
down is only reached when the check passes.

This happens when the device tree places the LPC host controller node
under a parent that is not an AST2500 LPC v2 node, for example an old or
wrong device tree. Every attempt to acquire the LPC regmap then leaks one
node reference.

Drop the reference before returning on the mismatch, as the GFX branch of
the same function already does for its node.

Fixes: eaffd32bea0c ("pinctrl: aspeed-g5: Adapt to new LPC device tree layout")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      353353309b0f pinctrl: single: fix refcount leak in pcs_add_gpio_func()  (of_node_put() added on an early-return path after of_parse_phandle())
      e825c79ef914 pinctrl: renesas: rzt2h: Fix device node leak in rzt2h_gpio_register()  (same missing of_node_put() after a phandle lookup)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
index b0cba0f3e17e..9fe328c2e121 100644
--- a/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
+++ b/drivers/pinctrl/aspeed/pinctrl-aspeed-g5.c
@@ -2652,8 +2652,10 @@ static struct regmap *aspeed_g5_acquire_regmap(struct aspeed_pinmux_data *ctx,
 		np = of_parse_phandle(ctx->dev->of_node,
 					"aspeed,external-nodes", 1);
 		if (np) {
-			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2"))
+			if (!of_device_is_compatible(np->parent, "aspeed,ast2500-lpc-v2")) {
+				of_node_put(np);
 				return ERR_PTR(-ENODEV);
+			}
 
 			map = syscon_node_to_regmap(np->parent);
 			of_node_put(np);
-- 
2.43.0


