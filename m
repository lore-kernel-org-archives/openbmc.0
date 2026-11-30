Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D84606A31A
	for <openbmc@archiver.kernel.org>; Tue,  1 Dec 2026 12:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZUd5uXb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf0Wk67pdz3ccW;
	Tue, 01 Dec 2026 23:27:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796128034;
	cv=none; b=CrzKnp6QLRhQEmsVvEaJrAYYQc7BcvQiJVM3FNhR2KMkZlqyWT+3fFiAmJyj6TM6xodj9FLorojqZDf6lMlkKdkHNX2HMTmpUdObxJGjEdtHJ+/HfgvWdhNRu/f3c8glaJpVBLpctjRsJs8RKrrONuBVKtYcUt2u4pFdV2wvx/lICbtaWzTPT+7JeUew0AA5k/iKxIXTdurkfzOIf63qbK6bIc6ZsPlSUY9sfev2gUQmqeuoz1O57vTgYdmq+KI+aGyz660RzcmpZNGHqzBnZSvyygo156DFr9xNKQf3pLw5lqVh9soOQb8ipz45k6aLwwENNF+YIZFEQLRG3m65lA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796128034; c=relaxed/relaxed;
	bh=kdFeUPD7Zog8ntePvqfax7Gk0m4K5OnpsCfMoM3CE1k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=FnShfg5RP/UIfB9rPM0sy9lne0Eb71WqWm/lFgxvcTKocToVP1nQtSwgDJ2bA93s/JgFyA+R2PtOiKqa/tQUn8aY7cEFl8muRB+ATPEl6xouFYYIr7LSYdNbk5c3YCOPe2hkk1FCAY9Wl8sJGt1Vfv/Tgdt5Lx0uAiR964EDLBTBgt1pWhDGSEBGQo9midJQHWa6+V8PubYj/fRyuBmuEleuhepzX9NCatXOB98OE0tNzndXqf37kcVrsd97593vMPf6iXQT/QCkCpoHFFv2UV4rRMwfPawRqELJvAswznAVbW2vp5/tLy3KesQnvYs9EOH+2/deeiuL2OcEGM6NIA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZUd5uXb; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZUd5uXb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf0Wk0176z3cbQ
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 23:27:13 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6808D40596;
	Tue,  1 Dec 2026 12:27:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3B61F0089A;
	Tue,  1 Dec 2026 12:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128031;
	bh=kdFeUPD7Zog8ntePvqfax7Gk0m4K5OnpsCfMoM3CE1k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CZUd5uXbqo1vjHA1E4ED2B2gypFZkAk1dV28S1LB2QfGTbMlBigeIupRqYIsbHXjG
	 P707aw4yBwV/kEktrkpHtg2pH8t/hz0mFVzHpVX4lV/aLxmb5Hlr0gGYOWJ0zqdCTa
	 J6Z0kRgdBWJbbZnKOMEh+MTpyV5zadMgqxR7ZlqCkfkuey/RcMcsaX8F3vRjGwCklC
	 HNfrbu4XkjZvHrXgmZ/53pOLXVPOBQual4VN9lgAkRm0C47uku/V5bSbf2cLc0m1bf
	 seJjuZHUnQ4J/PCDchMEEfrF9jQFIk4tRQOXrjDFNgQljX4/2qDdSgyZ+xbugjJVnC
	 9DWPqdPqYlPxQ==
From: Mark Brown <broonie@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: andrew@codeconstruct.com.au, avifishman70@gmail.com, 
 tmaimon77@gmail.com, tali.perry1@gmail.com, venture@google.com, 
 yuenn@google.com, benjaminfair@google.com, linux-spi@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130133643.86108-1-hppiscas@163.com>
References: <20261130133643.86108-1-hppiscas@163.com>
Subject: Re: [PATCH] spi: npcm-fiu: select REGMAP_MMIO
Message-Id: <179606393326.253439.9447377559776405647.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:38:53 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1080; i=broonie@kernel.org;
 h=from:subject:message-id; bh=WdsxszjW67grmxgTDzlqvOpaSXKG8fI57MMbVK5KEbo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL59kov9Vn3jd+5Y0d1S1jqrY3akmeU/p00FrCWvNbGs
 KuXYf7zjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEyEYxHDP8WJZ1qP7PJZvqpg
 jk7NyYW+jd82B2adWMcfbbA8u+9T7zGGv5J5tXxWxT8MOcQcu5/ujmnn5cib9paPZ5OG/PlfjpW
 ijAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 21:36:43 +0800, Pengpeng Hou wrote:
> spi: npcm-fiu: select REGMAP_MMIO

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: npcm-fiu: select REGMAP_MMIO
      https://git.kernel.org/broonie/spi/c/fc8786328c96

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


