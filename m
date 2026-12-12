Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB54606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=HMZOzo88
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrd6M87z3c00;
	Sat, 12 Dec 2026 11:19:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034753;
	cv=none; b=K22DiDS1cK/4VI4+1l18mcRxjxel0jzS8iYZY1kiHZxqSz+Q0Rt+Zmn/uxoM5yEs2DhA9UB5HH0AWjR6LbVgj844HikUCdWlnjoq83xnTR/GFpc9JTrOkp6iyeCwBVhVcufWE1+J6isY3VPAlB9TJo6GV0PRrF4lhcriZZ9PsrURpyJ8Vu/t1z90yG447mHBhTHkMCUWPIvX2mRLbwj5FDVfvGclit5StH+vgqS+BD6mF/xtqtM4Lh3XQGL/n8GZ5gdQ/OCVeJlR+YB3Vd3z0JE49sYYAc47/ny1hryWVTX0vAxoZszB/Ok/5St/RC5yD2or0OyqM7spbxWTocq35A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034753; c=relaxed/relaxed;
	bh=fANz608uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=j21WelAPPUJML4eDrgvhB/FBsxX9ZzdPYEmiZkat9KXBmW9cNKkjCQggeQYeXf9ftYHGkd3JB8I92qxRQG4WU+8HrHab+YS12gEWtu0X2hVpEQhn19/AgctN8RCgQSDokmpyfDmo7SWZ+GtMVQ1wTZ0Upf4SGeNbgKnzfBSLjpe/orPyw1jGYmMbGTrVbAKxLj5pDUcr3CnJqXEFNJKGvf7vOaR7e+xJWDoiTYedKWCTNVyLw5ecdEGnt34M8qR4UPDPI1wnCyLdZage6i54HX3dahd1h+gt9b8/7FrGJAmDhmyxtv2TufVFpPoKr9i7M9kbo5QaxlnFHch/Q7SWqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=HMZOzo88; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=HMZOzo88;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrc3RYQz30hq
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:12 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF1tTfz1XMlXD;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=fANz6
	08uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=; b=HMZOzo883EFpKsic1nfa0
	0s2AqYSoAOlv0KPO9MIpLigsy3yNFQ7vaAQaPaafTEQKK+NsKZjrQ8D4HaqsIGgr
	OCzmyluOVd5Y+JdTBhxry6t9KC9UI9exbz+O89ckzzXnoy9fLIDVx4mEdtkHEj0O
	kqta9/d9FuYT9KG6sc60WGRCb7UoWZk6uvgcbfDtchANdQ7RkrfeWmfcPAmOiZuh
	SILiw4GeEEh3mZlTM7K2te+Tv1fryd11Y0c16eZz6sYclu5jAeln34lkVoBu4eP5
	e34VMhl49Hz2rspv8S+ijV9MaqNUK4BWOjJJr9sf2R5jmTARlflDWiJC+j5kUZtB
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id mA6P_fud5Ezz; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl93Sdpz1XMfsM;
	Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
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
Subject: [PATCH 23/23] hwmon: (npcm750-pwm-fan) Enable compiler context analysis
Date: Fri, 11 Dec 2026 16:14:04 -0800
Message-ID: <19d51e23a46af25f8bf739f641984757cb7f62dd.1797034230.git.bvanassche@acm.org>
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

Enable compiler context analysis for npcm750-pwm-fan.o in
drivers/hwmon/Makefile so the compiler verifies all lock requirements
and __guarded_by() annotations in the driver.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..46e9d159d6a4 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -194,6 +194,7 @@ obj-$(CONFIG_SENSORS_NCT6775_I2C) +=3D nct6775-i2c.o
 obj-$(CONFIG_SENSORS_NCT7363)	+=3D nct7363.o
 obj-$(CONFIG_SENSORS_NCT7802)	+=3D nct7802.o
 obj-$(CONFIG_SENSORS_NCT7904)	+=3D nct7904.o
+CONTEXT_ANALYSIS_npcm750-pwm-fan.o :=3D y
 obj-$(CONFIG_SENSORS_NPCM7XX)	+=3D npcm750-pwm-fan.o
 obj-$(CONFIG_SENSORS_NSA320)	+=3D nsa320-hwmon.o
 obj-$(CONFIG_SENSORS_NTC_THERMISTOR)	+=3D ntc_thermistor.o

