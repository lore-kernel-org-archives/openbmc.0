Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F8E2606A335
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 17:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq9mQFme
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgM965Mv6z2xlq;
	Fri, 04 Dec 2026 04:30:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796319050;
	cv=none; b=marIdkvSTPZhaT+HLt+kGq1rZVHYSnzO2/ZzKeVIDBLlHywW6CsbXtjIgvCTgZ5AUYsIM2JQ+qvPlJxdBCALjaaDls2GdzWuVyZBnha8tUEDHTYGjgvnRtwYVsnXIazBzUow+FhLA0/bFgD6gw2oWO2Z5trduSnpGVhWolGyr6AltIA9iLjdDBVV8XC1/qDrT2/4UcyjfmDSJCbg76umHEDc3DJVxA/ooU1OCQ9gfyMaID4uvc9OGgk8j3GVo2d+5KA7bKLMPtAdCtzR0pcUXTiXP8ohNLBmiBEvEudf4GYXE6rFAv3O+/oC3FqLMt0/Yq+pzYHHJuUsMHzr3+fClg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796319050; c=relaxed/relaxed;
	bh=qJG/dMb0eKBtrpuWxVYcE/tLM3cIBa/RvuSsba7GmBo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=bPihuyT3Gb3cGiGx/qUZojyE6eUSS8XSR7q8rBOvqsgm36OLzTFYJFYOl/aC9Mvc4m4K5VPxRZjWa0v0K+WNSGy0t35+Awr+4QIkcr+D/qR7UwOaMnnm5fSDRF86cMyxdobn+ZSZkYFEPcfauS478kJgvCkrPPjf7B7f971O4ElIqKO2SeinB/M+/6t4Dl1NvERLWQ0eU1XrnBc3sGuWftJnKxclm5mqOeKnfGm/cd7Eva8dkbUwFtfGtFd7YDHj9mfppWLChPYMxi9hDr6Tem1K7blYXLh3hXY5RTQ4XFr6xvl3zfHSbKUXovWxu7LObGLTYMFVfR2VL8GA+4EgZA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq9mQFme; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq9mQFme;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgM953Mrsz2xKx
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 04:30:49 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 091AA417DD;
	Thu,  3 Dec 2026 17:30:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D141F000C1;
	Thu,  3 Dec 2026 17:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319046;
	bh=qJG/dMb0eKBtrpuWxVYcE/tLM3cIBa/RvuSsba7GmBo=;
	h=From:To:Cc:Subject:Date;
	b=Bq9mQFmeSWXyFfOvY15U1R+uSze7jHmY//qnq2LsGlKthIEJuz2rU5kZ08QRj6DYR
	 ecAX/zi1LTQcS3qdaCiABZVADHpvWfAGCVv3+xCEjgjtOlJUPVDggB388n5Oiw4ol7
	 IDcMG08ptWnwH2X//PfrMg7VxIteTLyYqbbrOcLwPcD0NT/3lTmkEd3f/yKENdBHRC
	 ZXSJkhm+/1Qu/HJwFFrsnTpXywYXI3MKQ6GxKL5WY3HLrRE9cKBQ1nvSE2PZg7jzeN
	 Opvf6DEZdvJ0MvQp6++aq0zOwi4aYHYU/BJKpGyPJT/HaV1L+h0LLqV0wVWwJHf0k/
	 sccH6hOFX7Uxw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Aaron Plattner <aplattner@nvidia.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Al Stone <al.stone@linaro.org>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Fu Wei <fu.wei@linaro.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-watchdog@vger.kernel.org,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	Support Opensource <support.opensource@diasemi.com>,
	Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Timur Tabi <timur@codeaurora.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 0/6] watchdog: Fix High issues reported by Sashiko
Date: Thu,  3 Dec 2026 17:30:03 +0000
Message-ID: <20261203173039.1142495-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

Cc: "Jonathan Neuschäfer" <j.neuschaefer@gmx.net>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: Aaron Plattner <aplattner@nvidia.com>
Cc: Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>
Cc: Al Stone <al.stone@linaro.org>
Cc: Alan Cox <alan@lxorguk.ukuu.org.uk>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Avi Fishman <avifishman70@gmail.com>
Cc: Benjamin Fair <benjaminfair@google.com>
Cc: Cavium Inc <support@cavium.com>
Cc: David Daney <ddaney@caviumnetworks.com>
Cc: Fu Wei <fu.wei@linaro.org>
Cc: Guenter Roeck <linux@roeck-us.net>
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-watchdog@vger.kernel.org
Cc: Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>
Cc: Nancy Yuen <yuenn@google.com>
Cc: openbmc@lists.ozlabs.org
Cc: Patrick Venture <venture@google.com>
Cc: Primoz Fiser <primoz.fiser@norik.com>
Cc: Serge Semin <Sergey.Semin@baikalelectronics.ru>
Cc: Support Opensource <support.opensource@diasemi.com>
Cc: Suravee Suthikulpanit <Suravee.Suthikulpanit@amd.com>
Cc: Tali Perry <tali.perry1@gmail.com>
Cc: Timur Tabi <timur@codeaurora.org>
Cc: Tomer Maimon <tmaimon77@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>

Lee Jones (6):
  watchdog: da9063: Stop ping worker on system suspend
  watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
    resume
  watchdog: npcm: Enable clock before checking running state in probe
  watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
  watchdog: octeon-wdt: Serialise countdown and IRQ state with raw
    spinlock
  watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms
    calculation

 drivers/watchdog/da9063_wdt.c      |  2 ++
 drivers/watchdog/dw_wdt.c          | 21 +++++++++++++--
 drivers/watchdog/npcm_wdt.c        | 17 +++++++++---
 drivers/watchdog/octeon-wdt-main.c | 43 ++++++++++++++++++++++++++----
 drivers/watchdog/rzv2h_wdt.c       |  6 +++--
 drivers/watchdog/sbsa_gwdt.c       | 30 +++++++++++----------
 6 files changed, 93 insertions(+), 26 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog


