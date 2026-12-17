Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BACA606A329
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 20:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMTCMH+r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr2RZ6VQHz304x;
	Fri, 18 Dec 2026 07:28:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797539306;
	cv=none; b=P5AaJ4cBuEvq0UY+ukruBAvuPcRrEB7a84kVmKGkKKA2hes6dtXsG1hnyaT/tDbHXAlRE019L7LIPa/F2Rvn2LYnImHk1wLGJvsXT125NdUvO+hKcl6rzBojnqiq3XRDBYUO5WQv8RvWfgvbqbjH7MgK2cRYcWuDt1MKiM2+nzfCI2+R04xhJfAXKaP1PzunZh56KQTdfopsKU0HLaviTSkEIxcowZI7/KHGCE2HZ0wr7kXjhwOPWAhzpH5jQV954mt/qXl6QTyfJGOf8z82969BCNX27aQ4tA+YyOCxt3Jg+XJwavrcBb/TBUp/IsXWU1/jMzRGFE9n6QpmmB2eCA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797539306; c=relaxed/relaxed;
	bh=cDg5SnfK3rPmvs0xb4bA3Mja0yKKwWIfjgxnuD9O+Co=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JJmX6NQ9rVzehwJLW6BIIAjuruxXuHHK79cfm8SqAwSKDiKgt66u75wEC7ne7kQV0SLpAsXLA71yKghz//knLW2Li439ik1WuyQC89XeWgaTZP9GCXdOgTSLuobLuv0NXDiH3VfP1YO+XBC0nRgW8tBd6QZc6w8Mwl0iGbIz1VzR2ior7FPGz9KHznweM7qEREpuoefTDl6iC1vvPdkTigeTRtGHiH2ZUv/U5Vp+aBZksGsOcmwdbkhJQIXHt2T4oMhLvE/bVJ85JJjcZtlEmG6D3cLJmoIMCvbNmrsKi6romxnN3KnheDCVAATsd4+eVsOM2CGqBVSvOyHWHQ54Mg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMTCMH+r; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMTCMH+r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr2RY3Zf6z2yr0
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 07:28:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 057FC40A3F;
	Thu, 17 Dec 2026 20:28:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CAF1F008B5;
	Thu, 17 Dec 2026 20:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539303;
	bh=cDg5SnfK3rPmvs0xb4bA3Mja0yKKwWIfjgxnuD9O+Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMTCMH+rO0MZPCk519IYX1jhEwZn5bZ0wuyTDKOyNmN5O9DXbcxF6UjM3S2I8ARZh
	 exY0pV45lLfHLYmG3xkrVdHJjQIQAgWDMjeuvXsu5ympJ/0hOv747CDnHszIEcAI5g
	 ZRiOy4Aeg5A6SErIPIg8dY/ZN1wh4eCtZilz/zG+MJiNQ9Tkmr3NWSUJb3ehiDX04Y
	 d0+GkjXJqV1KJCtClSBjzNohKnHZVbBj5SDXVS1QkCWhjMi7lmDMHUBORwgZ3CJvHz
	 S/sgm29TknT0ExI1KR2JF+eysil7wuzif8xtygRoayazuwpQT7YVA0k+OpgBDNlyNT
	 BIE/vqCMzvdIw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Eric Liu <liuer@nvidia.com>,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	openbmc@lists.ozlabs.org,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 06/10] rtc: nct3018y: fix clock provider use-after-free and leak on unbind
Date: Thu, 17 Dec 2026 20:26:29 +0000
Message-ID: <20261217202727.3810229-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217202727.3810229-1-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-nct3018y.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-nct3018y.c b/drivers/rtc/rtc-nct3018y.c
index c770450e48b4..8349ddd1a9d6 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog


