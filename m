Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B2606A31A
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4mz50z1z30P3;
	Sun, 13 Dec 2026 12:03:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123794;
	cv=none; b=iPSK0L2iob6C0F8OMc0ik0Z2LjjFqaIhqXqacDo2PS2+6JNrKBegJ1IgJsASj5fS5rQAi/nQPYo/QWu2tbRaFEk9BvUPo7pMc5zHgg4PtaPRV8YzYkmdW4gy0DxTDfAwNZCt3C4s/IPE9k8MIMb+Y2cAIai3PoAJilNX2SE8HtYvjB56k9CiQMrDN/6A/cEX6HsylLpQ8S+3Dugqy2N+sCB8OIgLOxBJ3cDJXTB6mIxWP1TMH8wzyHEpAr4kgc6nV2w8FOZETt47a2RXp3dE+ti+QY2IFbHNdlOw+La9zm6sAOGi+v5/+tLG6set9V0OHqiXQKy58eiEQYhytjApGg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123794; c=relaxed/relaxed;
	bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WWj4ZPPc/c0iJmVVnVBR+Xqc+dUzuJsjulLBCfRYcXwc1hQPsDx07haWtacuvtArERFJRAMg4uawY8pdV2ZQOK+Xe6tNhyZ5/kfShRDY7CIScUGoY6jeYDQRNaHX3qeZxdrLuUjnLShWhLW7Tp21iUMrWm+zNnj9S4/h0vMRrn8LE4kqL1QGjxx10XJOc0amsIZPPKJ5gw+Q5qsMn1mpG/6RFnP1merlG72lPCWVIE3AdvP4YVrUl6vV7IuCjdcClgNAC9OTaIJvwjzeVrrpOvR62d3cY5afU7wBA8MJmZz9l7AyALbW199CMEMWHWQdWOReBA3lxLA9sybXkUWq7g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojRpSPlw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4mt6XRsz2ySS
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 12:03:10 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f037bc348dso17828715ad.0
        for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 17:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123788; x=1797728588; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=ojRpSPlwSEsNybbyz+atdVQCTtz2Lxqo0Tr3UFbDTkiI3DLjtP8SqVWdykKA+ylyVw
         E0/9f1JoKgnYK+Id83l6zT491k8kAyEh8hgHLHRoVEB0CwmNc7/HUygRDWGBT85tRMum
         II6Th6ZKWhJTQoi4C0GuMQbUUG8HTEoq1N8/9h7Z5z6feYWkAqKTNGTFuKDbwBnny8VS
         zKnecM13+3VA6qUBZdlBz3wAkO1q+Z6hFKG6F4NVQnLRil9OL17lB1MH0wcbcQg8Jxj+
         3rFuI/VOIp5Cs0YGF8AoZuxzKT3Z4SLN96MqHSYfgYn9lbAe3GuFCEsHK4AiXE/DNQse
         B8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123788; x=1797728588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=EnGcLqkBOmoQ+sYvyHNEhNKx0JrzqjmoidCEqcrgknU3R5iJZBKQpxGVKu4fVVVYZI
         WuCGElstBO+XHjLacx+9ijht5OzTrQJYuwMHMgUKPNCquRnIysON9gwfMTuBSkBSyFr1
         7RooDznShd+TzHOv1r7T0ZYCJJ5v0eeIaSuT9yKDEipAQt0AeAEA15k3j9VZM8KJ0xS/
         B73ZxMnj7zpPRgDpQc//fud7R2y2o66qReSMbjXbe3WKhclApsdXUzM8GBawBIL3SxSz
         5wkFiV0yxutQdfcw3QK4vFsAnJOTd+0rSI5d758iNaaTMe1X3+YTDEZcX8Tj1uW3xoVx
         Mzyg==
X-Forwarded-Encrypted: i=1; AL+hErFrmhvPJDLoOSxaHU4ueFquZ+OLPI4ceED52+fL+Hj3dPVmjnlTU54DmNvcAtoF117y6YYPfiBW@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEjGNJFqBNMUeD7f7QySD91f1NFo5qOEGNGctEImiMJPHYtNrmn
	bLUQOps0dOJBYb2d6EkJw+IEvoFHaxZcJSvDBOHBa6ja6DhozpFqw2p5McnMkErzcuI=
X-Gm-Gg: AZFdTZdsEiewnqtdoGhH00WoJieOfOVKNMcCOgWQIdvqrWpVqGGacDbftGNU44yhNrR
	rZ3UP48rk/P3GgZVTFyGoxXuiZA0IjxGQPL3TrEq9e8KgZ1kZrhgkmEZWvFeWj+u2BDe93cAMxW
	SVe9I4unmXJbSXG/erhZI7IVvBq2Ri5znyDx6McZ6W7noaVLdpHbKe1xK2zt7WHps/oiF+TOQTx
	ZzoZ0Mt4SCd7tZY6NaiGOxOCjVJPpk4Nvdc+RV7iCjvshLvwRo9VCkwQZWm+OE5BjwwzYsnv0aA
	xPDH5/ZpzY3SfWTy8F+adrgY44FiQvDUuOlRaP4Bw3Ijf7VujxbGhBouu9UJQLkqY8P+tn0L1ax
	MBvYZtk8JxKTEIwTlDrQiGXZNrpz2U7kbniIhjOs3CqwTR74lasBPIrqmzHpxgURI188dyTZa/4
	KmiFbkukD+KL8Ocp+jWAqMEiLjgq6hmb8A9RP1UdfABbIeFivE/BaUJXA8lk0DqWI4z263ixhgE
	G36nGfMftsvlnJ0U7nYKkw1uCNIsdzgaloCvh44fjWcXAJuZvzGd8abos/akoXxZVC2gD9TjSqY
	ujZZyCdAkkb2Ly0AFzR5zJ51x3pb4fcO2W+XoH+Hb2cvs34uZbbXSzYALIjJarwvPjWs5zmTmXp
	/KXhdXwpBz4DkPw==
X-Received: by 2002:a17:903:1b06:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f49f597afdmr23294385ad.61.1797123788381;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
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
Subject: [PATCH v2 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Sun, 13 Dec 2026 01:03:01 +0000
Message-ID: <1ce0281fd3dd370421d0d463749bec0c1f0393e4.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.
While here, terminate the error message with a newline.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..3e62e5e63 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -111,23 +111,28 @@ EXPORT_SYMBOL(kcs_bmc_init_device);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
-	int error = 0;
 	int rc;
 
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
 		rc = drv->ops->add_device(kcs_bmc);
-		if (!rc)
-			continue;
-
-		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
-			kcs_bmc->channel, rc);
-		error = rc;
+		if (rc)
+			goto err_remove;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-	return error;
+	return 0;
+
+err_remove:
+	dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d\n",
+		kcs_bmc->channel, rc);
+	list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+		drv->ops->remove_device(kcs_bmc);
+	list_del(&kcs_bmc->entry);
+	mutex_unlock(&kcs_bmc_lock);
+
+	return rc;
 }
 EXPORT_SYMBOL(kcs_bmc_add_device);
 
-- 
2.56.1.987.g2ec0ab4260-goog


