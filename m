Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37399606A68B
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 17:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/ahsPLR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgM9X70Fvz2xyj;
	Fri, 04 Dec 2026 04:31:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796319072;
	cv=none; b=Qt0dufn7NLNxS2kWSbuj2MQOE3mlIhQjp8Pv+EbaJMJo9VsXC+jGHM63w5tGfQUrxiBC4jq3eJvx34AaBGoo4gt5ppr+KmFgOBfziM7I5sYvGz9/Ayk5wAx9rqUwMNH2RcllvL7XfOgv63GI7E0ie5n8hGmq2w92n7kFYJ6cqq4vg1m2S42eGieiDAhpk5QSISnaQNZE2LlZmRq0ifQq1QlqC1PJTFAoBy2HhnFMN0nHgBetC3XTVb0c3zZ5Bid3hFy0c5mFtKh3oTxTKhGxxK2W70uc0z3CdHoKmv/tHA3DF4HFo7h4FGvRyuZvuf5vcPGgI+9IWGYITRyd+3Lm/A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796319072; c=relaxed/relaxed;
	bh=gvVNka/tCXVPNAbTSDE3djE9X4kYO0PWg5pnBXGvUGs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WibQplyCRpTLU++PkcG/DgLJUhx+lKwcFf3hO7F+t8qUvHhxD8kCV5lFFpibMCjSJkTRZOvbfOgzyI/JyanGnt+L7jgl80d5XTM/BXB8GZVamBqvz9fzk7KfJk3yvs+8AVmzqWX9/HkKy0GpbWZE+HV5BHweFdK2IqDnKsPF7a4iH/Wht8IvgWBwVbWNFKfCcR+/3KYNwAKc0Vcbns8m6qOQgJRtjtlpO81Q7q8Vi9vpfKyBn4YB2wnhG4w/8gexW8Os6+UrHjFGakRI9LD4GBY+ADa/EsMbM2chWD9TqGXEA1ghv/2ZWC/FuJyfGBM/mw9FXrry6nKp3ShRITQhXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/ahsPLR; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/ahsPLR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgM9W3NYsz2xKx
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 04:31:11 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7AF6061108;
	Thu,  3 Dec 2026 17:31:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA6F1F00893;
	Thu,  3 Dec 2026 17:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319068;
	bh=gvVNka/tCXVPNAbTSDE3djE9X4kYO0PWg5pnBXGvUGs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R/ahsPLRSR1xz4RJVkR4MCOqWdQgioijtqGyR9uyHqtNgbsP++HItX5hP84HSmAGr
	 2CxMJTOsNVQC7wwZDk9Rhg/PpZcl8MW+5aIWCnJwRJK2xpZ1w1T+aoznlm9NXcQUEo
	 KOWnZu8Ux0+72fvLOPp60/8Mv6i73ZOFsScC1XWIL+MZeP0cH3krgN3RvID2gti5MY
	 20DwTC1Jk1LwgU3K9MBXT2vY2V9IJX4hBKDK1QIsuqKE1qRvkVR3IRKDu1vxIV28Jk
	 JP1tOrr+rccoN6wR/r5jIxhvJGCJJSMj1kY/0HZSdjzI0dAwN19MjmnRf7N80AXBt7
	 fGlxmaMRj+VZA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	openbmc@lists.ozlabs.org,
	linux-watchdog@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu,  3 Dec 2026 17:30:06 +0000
Message-ID: <20261203173039.1142495-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203173039.1142495-1-lee@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

npcm_wdt_probe() obtains the watchdog clock via
devm_clk_get_optional_prepared() and immediately calls
npcm_is_running(), reading the watchdog register before clk_enable() has
been invoked.  On platforms with a gated peripheral clock, this causes
an unclocked MMIO access during probe.

Enable the clock before calling npcm_is_running(), start the watchdog
via __npcm_wdt_start() if it is already running (disabling the clock
otherwise), and disable the clock on subsequent probe error paths if it
was left enabled.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/watchdog/npcm_wdt.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/npcm_wdt.c b/drivers/watchdog/npcm_wdt.c
index df7f66e77965..7a05673da4fc 100644
--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -448,24 +448,35 @@ static int npcm_wdt_probe(struct platform_device *pdev)
 
 	npcm_get_reset_status(wdt, dev, data, start);
 
+	ret = clk_enable(wdt->clk);
+	if (ret)
+		return ret;
+
 	if (npcm_is_running(&wdt->wdd)) {
 		/* Restart with the default or device-tree specified timeout */
-		npcm_wdt_start(&wdt->wdd);
+		__npcm_wdt_start(&wdt->wdd);
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
+	} else {
+		clk_disable(wdt->clk);
 	}
 
 	ret = devm_request_irq(dev, irq, npcm_wdt_interrupt, 0, "watchdog",
 			       wdt);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	dev_info(dev, "NPCM watchdog driver enabled\n");
 
 	return 0;
+
+err_disable_clk:
+	if (watchdog_hw_running(&wdt->wdd))
+		clk_disable(wdt->clk);
+	return ret;
 }
 
 #ifdef CONFIG_OF
-- 
2.56.1.911.g883d8bcb20-goog


