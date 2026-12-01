Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E0E606A31A
	for <openbmc@archiver.kernel.org>; Tue,  1 Dec 2026 11:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdiLcxoO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdzrJ5SXvz3cVg;
	Tue, 01 Dec 2026 22:56:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796124146;
	cv=none; b=Vc+Hr3UlCXD8B29at1/JZE/8QMvDxWlU5hCmUV4ZkMQLMOlLGNG8or/l6uUycHF0sH89FQiu7l20oLHd5eDS0spCbvJ2vFIrrLi4J8Qs84v/kAG9yOLF9L9atLwnwYvzoBIcWD8d0pcmm3Ms9RaTboJGDs1NdYxb5fzmyFvgKPqRBDInzIePtErmlTKfhHyrq+K430wDt0JxO5pH9/zaKMcKYFTXJQLwYO+Ulzqx9lIshzLHoAwNC844hiBBAR+xEcPdRWfZU8DZMyY263qTs03UzclEol4ujGGgh2AijWbx4GdH2g95A6/+T0z/Y+i0lpU+iaf6X4IGFDnULpZ3Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796124146; c=relaxed/relaxed;
	bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=c7QWxlyDgFNDcUmosDS0KBBqa0pIKvII3wST3dyO+glsvQ6Y80DojBz3R07VMt8ZxZFgj9PVOH3tc1XQupicb7D4zAY5kTz26GwB36ei1xdc52+Kw44ff2CGKoafpKWrp9PqJo1OQhbCRsoex/NwAV1AjMRL2RbMpHJa6gO2bTBRAw6iANXyvuNZfji7vBJ3Tl/F4S1FRnA2q4l3e/pcRqw5G5VGKEmB3D1p8wV4K7qusIaD2yyx3D5R792ufcyVOdB48giXhgCQHbp8CSc0bzk+Fb+7J5lOhSHdsxBpReHr+gXIz+cbOV+yWv075Z2nuN9hReMSmkKN9mhje5I0WA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdiLcxoO; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=a.s.protopopov@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdiLcxoO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=a.s.protopopov@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdz4x3jMXz3cVt
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 22:22:24 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so119812515e9.3
        for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 03:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124141; x=1796728941; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
        b=xdiLcxoOfwcQEZ+rIjrSTe0ClQzAEg9xRw6cn7iwJbBo9ip9XuzyrtzXC008HKTcV7
         lcOsN3mVTtMtFzpqkvPsl5h8CPQsW8oFiqDkHRfi0LTA/vrYx87JTV0cLHGX0Jssz0QO
         oSkRc3YxLRtEbVpEuS0q4pgiRXk+i+AYkP2fK07lXuMcB3uttL3O8Rh4AqkKLgAbk/5g
         am3VaEFjZmiNiJCwO/cuwnBC+jcGNmQVeos5gtCp9t7SFyHHRPkBW+aF3wWi+jjx+x6W
         V3Wd8X8mJZIw1kOUKzX4ZMjCY1HO+eR9SgDn+MlrSd9cC+hhULRaXd5B9lpKk4RrHpHl
         8+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124141; x=1796728941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+c/+spyfA8XC1K+ixJlKCT6ZljaW8jbxmAckOTjfnA8=;
        b=bJ68L2BBaJdZqJM+6CUPWlud+VWkSREkbarwe75TvIyZqvK/IeoVreM0yOI1Fqy/4u
         KPL3BM978y4EceeyGbkQ1Xf8IVaNskVD0jcZprTIplD1mEsrtyo9f8wX0gE4x6BAq111
         5QWwkHvQsrlzlLm3Pd8AewyKzuanuJall09VflzPPPisAd+wnhQBo+3Hk0K8/svmaqcl
         /RT4K1LKmqAOgjcl0tzdygkOd/UX0xqLGmLIP6aTIMtqCmgRt4QeQeyRGF+T+x/0scwc
         +K8TgmqvEbRZF3Djk5ZdtO2Vh3lZmQxclFsYkQkAszn58nJzRsSEGir8ITJU2imJJc/g
         MnXQ==
X-Forwarded-Encrypted: i=1; AL+hErEcmdcViyFIfBWVTXhyco8OA91Yrh23nOeSR3s5cUD6tapVpY9KP26EWlK9Ub9+oMueEYb1twAp@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/5Gvb16ilR9dNIHVUkFxkP3ZonlnO297EtV+eWZua5UOm/g9AZ
	RWLpv4LHY6J+aYid1nkhgvCca9Obp/9oDxxAe6RoJF4XPy4zs+GFSubb
X-Gm-Gg: AZFdTZd/k5YKNvdllstFkur6ZNqiAZu8BcEHduwhYY9n/etbDmVKeypesgvFVHHbIqz
	8fgJuwT/RbqmDdTvscd4TuYeiBvQUH0x6+UBkaRWMU5gLWKN+LTMaTnwwWgCIqZleRkt+2lG3d8
	+H9QPf1Mu9MscmYNxTlOzQQy2R6DA0QVVoh8RKiwf1znBTtM7pa6NURh+xR91ed1QXHL7KfTRaQ
	Aj/HD8qIPbdJvpO0bmvxwFkkWR+vjtV5hdp+4Z21N8uvtzdozk0eneHVd28MKMNsFPHFiHTfOdf
	cMhJsvnSCVntakrXcBdqNszYs1EKUR3WFIoMg2OaobvKOjdXl1HpFtZLiti2TvPaXjFHp9h5RiO
	hbvhHghEPUTZx+lecmDE1koXCPGf/b6OlYxsFqK39pPWLZ3NvI4AgLyaiRjoVB8r/7oAfqLxj0K
	p8n+RFojFK70oZp9WTEiKNW1BPhKUGbxrfrQM1pVP2s1y2q9JprsUdXbfodf3plVVUZ8IbSe1Wt
	XJJcI10JiGHlCI0G/vd0WmMBktfUh83v0UP15wypoO09cccMVIHgD+4v1Se+LR/LjZOaKOsm1vu
	GYlTrxKWXRlczE6lwUX3R0qxb6dhugHZVZnLr5N10agmQiw=
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr887926765e9.5.1796124140901;
        Tue, 01 Dec 2026 03:22:20 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1240269485e9.6.2026.12.01.03.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:20 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: =?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Mark Brown <broonie@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>
Subject: [PATCH] spi: wpcm-fiu: Check the error of the SHM syscon lookup
Date: Tue,  1 Dec 2026 11:34:05 +0000
Message-ID: <20261201113408.342584-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The wpcm_fiu_probe() function stores it in
fiu->shm_regmap and wpcm_fiu_stall_host() checks only for NULL. It
passes the error pointer to regmap_update_bits(), which leads to an
oops on the first operation.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Return the error from the
probe, so that it is retried.

Fixes: 1f8811a2613e ("spi: wpcm-fiu: Add driver for Nuvoton WPCM450 Flash Interface Unit (FIU)")
Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

It's one of three related changes, but for different trees.
See https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

This applies to the for-next and for-linus branches of
git://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git

 drivers/spi/spi-wpcm-fiu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/spi/spi-wpcm-fiu.c b/drivers/spi/spi-wpcm-fiu.c
index 884e5042bad5..6dd77a8de00b 100644
--- a/drivers/spi/spi-wpcm-fiu.c
+++ b/drivers/spi/spi-wpcm-fiu.c
@@ -464,6 +464,9 @@ static int wpcm_fiu_probe(struct platform_device *pdev)
 
 	fiu->memory_size = min_t(size_t, resource_size(res), MAX_MEMORY_SIZE_TOTAL);
 	fiu->shm_regmap = syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+	if (IS_ERR(fiu->shm_regmap))
+		return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+				     "Failed to look up SHM syscon\n");
 
 	wpcm_fiu_hw_init(fiu);
 

