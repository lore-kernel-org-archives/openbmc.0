Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF892606A69E
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkS6V2kXfz2yl0;
	Wed, 09 Dec 2026 05:24:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::42d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796754256;
	cv=none; b=gBBMan49yts30JDtnQvdpwMX41cXqGGD5VnfCIRsqsvn+b04lO72mmB0q77unWJNK5kFsTCSjclMkwL8ECr+O3EBO/U6C0vBy9zw21CSrv3gy+MZ/Isaabo68EljsZ8ezhrs1nHwh117SrsvlscA1ZCyNv3SbtKu9/M1aOWXjfzSxExdq5dM3hH8xD+IKtB4CrZchTTCmIEJHwU/10fB97SLC7aSHpeSWuDC0DLCj8Bxq/XxkHs65BBWII6jDvbf80FIA0xurBKycWKkRtFOvUbYXTs9K7oTCdgyts9NsV0sd5AYMRl+9XqeKdTu21HSO1w1vlBkWnD7urDOOwVnTw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796754256; c=relaxed/relaxed;
	bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=K766A/YP6b3IIYVuYrig7H9oMf/TUvpcHDx3j1T8AQh5d1aTDkTnIBEJc49Tl6phlrIYFT8wm3RVCIS3wr98Y2ISRlzSmcRq/SDVAYGKf/O/sID7ButeH/OvOfUFpbPIg9Ah5ukvig6Pc0XlxcvcS5H/BoBCbq+M2kZh9jDnt75xMK14aIL49ATn9Z3BhrabzaHBNFSP6RaCcONdB6WOKwdWWWOePdQGe6lpaOC25LVrK3ycNYXCuiZcvhykUaCI1+P8x/vWBW8kixfudwSxKdaC3OklA0tt+aXolM5EJ1hyZnZGeBUwIu4CCuF/sghGjAfBA9Nn3Xu6BSlt2s5vyQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pzCLe74o;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::42d; helo=mail-pf1-x42d.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com [IPv6:2607:f8b0:4864:20::42d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkS6L4n4Dz2yVF
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:24:10 +1100 (AEDT)
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so58813b3a.2
        for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754248; x=1797359048; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=pzCLe74oELMMphC8mXRG21nh1nDN3+SmhPRyDKYlnFBDl8Cm45eFhdT8PNdNOFJO55
         Gx0EasqZUZUs1DKFT9DXajxCO7JwUm4PqNgclPK42Eqw1x6LGFnc9iT5P5JjzGXGL9tN
         s22/23cJ7MxiXlyT/aYCL5W0zW/ITkfyR/9Aw4yDP94vkZ2C2xOurNfMqAmTIjfaN9Ba
         PsxUk5+g78G9wyDI99J4gWOT2GtkbrI8HSyLyFwNCk+2FF8Seeci+vLjiQjemEgeT8Jx
         Fp4fwHemv0pkZiDfMfUcQqYu1xCi0vAbAp/N3FIdZxfLaDIz7frwqk0kAkDYiiEGQI3F
         4P/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754248; x=1797359048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=yzk8cACwidJVKqS8l9WfgCGBj6We8sEZgtDTUh1c2NMph7TMaAS2jf/MM7/cLiIJ1f
         USUzyQURLLvLLqmnHQp/VI+f2zSsXEUlONgsH60kHbfSCktOX20JrAHo0uIMHU/F9+g2
         5m62UFXpzniA9k66Y2k5bGWY6sd3gCrpGTiiuAY6XAkFTKQJVyyCViRFGWMbtkpu7dxq
         d4kD7R+EyrmUW74ynH8lt5LHynKukz2ns8d67YT8MmzVK/MyR4ji8Y8VofHe5WkGf2Bm
         LLFft265MMB3MK/tqcrOpgkQsUMxTjzzAg4W0KsGV/JJ8ZsrEt/8JbJ0PExskwMRGHkE
         iZCw==
X-Forwarded-Encrypted: i=1; AL+hErFqQ/riDLxziNY1qGfJoEeuVPW2E5BgxcopX85APa0YNCgPvAI/2K5E6/3EW+8UenGLxeMnuC1f@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/kjGD4teUjozeJGKJOeqlAtbIZh946DzQn4xWJD2eeWeaI/uh/
	k5mW6aPb/aeSAa0wHwZnw8OV4zqA/+IAQ2EUugjdQStrTYM+Lbs6iXhFYkm3ZhBzFKQ=
X-Gm-Gg: AZFdTZdGYHkZWhFDRShx7dTzBgEg0X+0PxG1e/I1UuT0uN97Z0/CrEv9Nr7BnlGzgH/
	UeFJI2qKJ/UcYpBrdr6Qn3EFhhcFm7TI8Pl1T5CU+QxwyNunym9o6cxupGBodLMOGe2pouDogo/
	LbbsSs7yXptPAb0Fa4nSRZSWrvOtVIeQ/lOgZY2CZ6ioVQUux1XWrV92Y92fBVwLJxCppcT7XBl
	9i1CaSIiG+GYJM2T917VH/U4BYT9nWqdTZa29GqxeGB55DPRaDTnUrzwmBcnoT3BxBXPZZ3Cv3t
	9F11JMmBkRMDP2WXAt8zXbQkoqq+NbTxGd042+qhPsgnfjkNQVn1OsoKopyMCIIy7d8+JGIQkYL
	AXJIY5B9bwvtzKDEpzteKuElUuBVuVbNgS++6e44qUhCTyzjqhnbCIF7WPsjkJXa1ajP6DrKMGa
	P4CYU3e2g8/x7s4uDuX/ekz2mEHcgE3kFLycqGRlx8gpKp351+I07OTIVK79FKv9Kn0YGsQpipz
	hANxE0K3yeXh3EbEv/yZxLMrxsYu7su/GwFcGsSorX6nq7hHjQApN7O1ZjjLdQdPstYpTJnCLwF
	GkESEh41JqdP11UjZQOSk5gbINjB4ylQZCuLiHKE4jZwVQosl9OXYi6tF+j8+BE4ow4FS5Xlla9
	waN5wpvABHtB5Dg==
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr418243b3a.33.1796754248080;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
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
Subject: [PATCH 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Tue,  8 Dec 2026 18:24:01 +0000
Message-ID: <f6512e14e94a72eabdac31ae5399d06f8eeb2416.1796754196.git.william@wkennington.com>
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

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..93c0086d5 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -123,7 +123,11 @@ int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 
 		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
 			kcs_bmc->channel, rc);
+		list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+			drv->ops->remove_device(kcs_bmc);
+		list_del(&kcs_bmc->entry);
 		error = rc;
+		break;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-- 
2.56.1.987.g2ec0ab4260-goog


