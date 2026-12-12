Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE14A606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JON9RYEs
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrd6Gjnz3byl;
	Sat, 12 Dec 2026 11:19:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034753;
	cv=none; b=ibZ91Mfm2ZDh4YC/nP2kaUUKZJ4xbRU2VOsWnm0EnPsL9GSu4Furw9jv2MVwlYI8DKOtsSEkna/XltZ0n6dOiyjNi76tRiC2Jwo4rUQN4TlwUYwf9Tf1/U/Wyortjn3YixAO+DEwJBLmvPn4VjBKeI7TX5soxg8wgHHviEu6qkW5nZyL3Ymh6InwG1jIS1DDAQLgErI5y+qe5BBN4yTuGNbEd8lpdgW49lT/1bEf8wiw5TyoJ4awxbBTnAgWUXNNKgL2fDe51e/dl6aVkO2AXIySU8mWhl6ySkfIMdJ+o9+sMZ1MTm32+4Sx6RZT89CSNREVMTLkKxPiQ2ORojAm1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034753; c=relaxed/relaxed;
	bh=evLx0vZxRXl9DE0S5/+3yN3MpBbEG3WXBxKLWjE9lVk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hi+L7VTR2Hh5PwI4zmHvd6q4j95FLYfYKxTBzRlCOo2IYhBF9PJpF8Ktd0DkSetWWy0NZGdjCR1lM20uRV1qNpo96ZhF+G/a3Vd9wexWLvPDGXapRKBlCgwqexhvm7Abwd1SxcV0B2emcnrees88yxIUD+QHvfTh9OX17QSV9Q8RpLiPhc3hV+WqNbyJKXHMcP7CQ/a0pz3ePp3UVu6g/unaHvaA2ps59sexiUixKE7hKz9N95BcJUuqtP1IzhlnIzyWvcqfAmZwpGCe/pms7z1HB1PxBMy1YsHtgAa0YOsd0P7p/1cQ0Nt9AJUyQpOIkRz6K2rBAQNz1KON+ylKdA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JON9RYEs; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JON9RYEs;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrc3YJ0z3bgw
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:12 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF3dhxz1XMfsM;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=evLx0
	vZxRXl9DE0S5/+3yN3MpBbEG3WXBxKLWjE9lVk=; b=JON9RYEs0w6XCg2IscfzO
	ySzCwxTUhKQsZ32yxtWOF3plFMw88ZX8QT0MJmrMfP/FZuna3aWHk+TRpoLlvuFz
	oqJcBlvzOMXodwEZNxM0y3A6i/B2uzA826x0lsnWCCktu0ZTVLTNcPgBMS6dof0/
	fYJDVkDBd4jP1rmM6+g3mSH1ltrmYBj2mFDDMxDHgLuPCp0IY6V6SuZsojQK5gWR
	tTvLVht8HGIfoH7oJUJOcWs5mMJ0M9cH9VRZ6ECSOnviRfqa9yfBznQNkP98LTFE
	KPCSYmmXD1ATXbrnNiQOL6fn8myEffQA5iK0r/lcpiuvljv2drsdGfwcs8wp1vUX
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id iPw3CRrjb2iV; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl83Fg0z1XMfrp;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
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
Subject: [PATCH 21/23] hwmon: (npcm750-pwm-fan) Clean up header inclusions
Date: Fri, 11 Dec 2026 16:14:02 -0800
Message-ID: <77c21786540598031b7974b87137364f6ce954b6.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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
index b00a1495437f..7f1dbf3f8b87 100644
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

