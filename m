Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC2B606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sQrO93fn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFcl4zYsz3c6q;
	Tue, 15 Dec 2026 09:45:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797288311;
	cv=none; b=bNPt3L526lm+KwtE/se1ZMZMnY1q7MEtYtlPgOM9BrQG+CX0oBWicVOdH7RjJSQ8zgtO7v7zuHsk9WDVcFRUX0JSGflnLjRLnKjTiTuD2Rbjwv2H4h2SO6SCbF+NR0SuoMQKpcj+Aaeetn1H/i658gBzPOEvdpd4YkUz6gZ231xoPjcvi/8Uy5GLEzGJWHpjpsJS0Ecs/sSh8hUpuqX7BJlYVQqeXsj0m+UyRx7Ca8S7UZIFNsnX6u3Il+UapR/AYljzN7KGEQq/CIFhils76Z6fzbWL3deKvzl5l809fu+m2BoAqlkEkpixnD2kbiTQ8Uf4ju+ImMmJa+Z55PsTFA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797288311; c=relaxed/relaxed;
	bh=DeSuTXmW9b69VKYptS0ME+UlSyMPTEDzDVQt+adK+kA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=h/oUTnWRw8kh8WGeiecmmUgA08Bi5EvcEj1HlemsXrsPGr/zrrfWBwmke+WIX/Zl2lM71Z53ubkXgFZiEcd8AKtelE9ltwcM986aD9okHQtuwvRkk0xnXHGne2vRdvLKNfyHPMOaS5pAIwINMwPT5VB1VGQCZCO4otkmSiAw9ohuVFVVC3CO69jjmTLKYw+queGMbnu4aGezvB1BMNx9pUg/vVMRKWr+wpOw5adHqAwN/qgCvNgrajDRh6TngOcTiCdSHdNdWh0Ptt0oik0t5cv8NSRUaWQLaKPVu2tQ/s3KyhLbg2PkCfkinSLdlEMlrn10Mspi3XBOt5Mh4GGvWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sQrO93fn; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sQrO93fn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFck2Fvxz30Qv
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:45:10 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNR321BzlfhQ4;
	Mon, 14 Dec 2026 22:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287668; x=1799879669; bh=DeSuT
	XmW9b69VKYptS0ME+UlSyMPTEDzDVQt+adK+kA=; b=sQrO93fn4RUQMfBlPkm4R
	6YbMTbTeJEAe3vWlfvxXTVlQgRNCXKLjhheF0j/Ww6K1oSlJ2iu5a+mlmOSuWsn0
	EHEu0pqsDN4ns6kYxL62A5O9SqS2LQj6pyECWk/9sTfgQ7BzoZVgickYFz6jYiO7
	BVhOmFJe9OHSH1HZ5yhUPX9C9r7Cxb79ATywWzYKjndM27er3v12sE2hGbqGqtby
	9vZkEcTE5AQ+uvBUiULmPjN+seht3srChWDFU/7qKou5FVsVpQomQnv6Cu8XqaHn
	zq8g/WIbObOhtJ+TqNk6bORc6NmWDREi5HEVZCrnm7o5TvZT2u1EFxE/mgd428br
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id X5KZfoc_RCaQ; Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNN1BjFzlfvq2;
	Mon, 14 Dec 2026 22:34:28 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 21/23] hwmon: (npcm750-pwm-fan) Clean up header inclusions
Date: Mon, 14 Dec 2026 14:34:02 -0800
Message-ID: <38f1eed0a11136c32229de418cafe78fb30e468a.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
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
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove unused <linux/of_address.h>, <linux/of_irq.h>, and <linux/sysfs.h>
includes, and directly include <linux/io.h>, <linux/jiffies.h>,
<linux/of.h>, and <linux/timer.h> for MMIO accessors, jiffies helpers,
device tree helpers, and kernel timers instead of relying on transitive
inclusions.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 448acd2330de..957d93bdfdf7 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -6,16 +6,17 @@
 #include <linux/device.h>
 #include <linux/hwmon.h>
 #include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/of_address.h>
-#include <linux/of_irq.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
-#include <linux/sysfs.h>
 #include <linux/thermal.h>
+#include <linux/timer.h>
=20
 /* NPCM7XX PWM registers */
 #define NPCM7XX_PWM_REG_BASE(base, n)    ((base) + ((n) * 0x1000L))

