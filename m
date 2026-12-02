Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E23606A32F
	for <openbmc@archiver.kernel.org>; Wed,  2 Dec 2026 20:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOTkA+I5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfq2M6nTLz3cZb;
	Thu, 03 Dec 2026 07:23:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796242987;
	cv=none; b=NqR5HU1Of7OCEDJNSgXmR+NWPuUcJLdbfBaopk8XtEkRJ9pWJBadm3mX51bUAhDd4+7jd509N6kWF56t7rEqvV8XT1Lgm3Ay0s6tIYAMGU8uD6UK1E0vKeYsu62TjYuwZFzdM97uDjSS4gyXUGK1zprrdk/ajjHgLnJGWHjpEHjhnlSnWFRjlzcfnZMpfi/hy4jm7KjotdXpk1/BnLbpVaxYk8VRHUxtBTcSD7SUDVNHAihPnU8/96NkcGpZ7kUy80bi9ceqR9ga4HXLrf9ozVt+SCnz2enW3phZAWyjDQ/PXaZeZ1e33ArLMQs7CrwBLHA3rTaH0KWgkyH4vPCMnw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796242987; c=relaxed/relaxed;
	bh=4EsEPpO6J2ZXXNLvE/fzciAM0u7i8SJ3Kn9N4+xDqUU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=ZXlitYZEjwHDs7KnJ+6QluEDC7duu1Zm5CsWf44ChinLVJfi+jT5r0iH8pdTxQpGYw5J81N6zfWruMIYtvUxbXyr/crBkc/pFpEHdHyNw+/NcVoG3mRzkoyLfpDwh7yls2enaXbyqrgphE7Eh5t6/NGvB4n0pN2SSqTcK92EZ5VrnvjrcDfdxteVdp998kBjZRcpiAGbYrLXIGEdN/3NVMU6CsKDym8WefwcNZX+S3zUnxxwIKfYj8oDPCxeak4zEqkAtxu7QfXECTc76yv00+KrPnDitez7fyOvWNVAvSXFh6jQlk6Bo0W0i0x/gmjlfGpeXHqX1gzXmbXuyMHFvA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOTkA+I5; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOTkA+I5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfq2L6R7Bz3cGt
	for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 07:23:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6279561417;
	Wed,  2 Dec 2026 20:23:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F771F00935;
	Wed,  2 Dec 2026 20:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242983;
	bh=4EsEPpO6J2ZXXNLvE/fzciAM0u7i8SJ3Kn9N4+xDqUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOTkA+I5VfsG6CUyZtj4Lwe6zZ7vTu6180bt+M5Xq4+1IbLCtCrnvRdZisuE6L8BF
	 H06nUOyomhp4iL2TS3H+vp/SNNQeSUUs/ERRrzeBVw2vcdt6tM2420mia3R1QuVDky
	 Y+bz/1hRUb/J82i6cRazSTUyuqo0+fq2hIdTVR/x5oRqlwn5Vd3nnQrS9oMR8Z8pIe
	 grIUBwA2CQ0lYLAfDFJzjRNAVuKbeqCr4mFhRGpiw3hVdNyPWSyR+XGR8MufiOKK2Z
	 ruWNxugoAXC6VTMniY3Ke6Go56KqrWpn0D6MRm6od6MNtbnqWALuV5U3p/I2vzhPE1
	 veI/O46i9eLXg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Eric Liu <liuer@nvidia.com>,
	linux-rtc@vger.kernel.org,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>
Subject: [PATCH v2 06/10] rtc: nct3018y: fix clock provider use-after-free and leak on unbind
Date: Wed,  2 Dec 2026 20:22:35 +0000
Message-ID: <dbb030117caf109fc25f3e5bfcbaa92b360fe300.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nct3018y_clkout_register_clk() registers the CLKOUT clock via
devm_clk_register() but adds the OF clock provider with unmanaged
of_clk_add_provider() and never removes it.  When the driver unbinds or
devm_rtc_register_device() fails, devres unregisters and frees struct
clk and nct3018y state while leaving a dangling pointer on the global
of_clk_providers list, leaking the provider entry and OF node reference
and causing a use-after-free on subsequent clock lookups.

Use devm_of_clk_add_hw_provider() so the OF clock provider is removed
automatically before the clock and driver state are released.

Fixes: 5adbaed16cc6 ("rtc: Add NCT3018Y real time clock driver")
Closes: https://sashiko.dev/#/bug/linux-9509654b-12c7-4bd1-b189-f52692af9457
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Avi Fishman <avifishman70@gmail.com>
Cc: Benjamin Fair <benjaminfair@google.com>
Cc: Eric Liu <liuer@nvidia.com>
Cc: linux-rtc@vger.kernel.org
Cc: Medad CChien <ctcchien@nuvoton.com>
Cc: Mia Lin <mimi05633@gmail.com>
Cc: Nancy Yuen <yuenn@google.com>
Cc: openbmc@lists.ozlabs.org
Cc: Patrick Venture <venture@google.com>
Cc: Tali Perry <tali.perry1@gmail.com>
Cc: Tomer Maimon <tmaimon77@gmail.com>

 drivers/rtc/rtc-nct3018y.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-nct3018y.c b/drivers/rtc/rtc-nct3018y.c
index 194ba077363a..caa2b21f4002 100644
--- a/drivers/rtc/rtc-nct3018y.c
+++ b/drivers/rtc/rtc-nct3018y.c
@@ -479,7 +479,8 @@ static struct clk *nct3018y_clkout_register_clk(struct nct3018y *nct3018y)
 	clk = devm_clk_register(&client->dev, &nct3018y->clkout_hw);
 
 	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
+					    &nct3018y->clkout_hw);
 
 	return clk;
 }
-- 
2.56.1.911.g883d8bcb20-goog


