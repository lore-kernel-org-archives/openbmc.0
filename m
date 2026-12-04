Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58211606A333
	for <openbmc@archiver.kernel.org>; Mon,  7 Dec 2026 12:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdLoKKU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjhqT19rmz2yDm;
	Mon, 07 Dec 2026 23:53:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796648020;
	cv=none; b=f4ITLEQBTGkQKkL5CaxD87WJ5i3DNUW3X9NHjBvePmtZviU8IfClD4p0ogP4qYC+5EQ5ufKi9aNPq1ELMfouySMaRMyUZvcpYzrS27QUiue+dGeV4cELcrUi1/AQXqzOrwq3DxpjnMfA0QKGLPOJD04xOSmZM0hUHSZ8AYeqXtSCT7o4mrUgykpddRJVNC8Mapr42N3Qx9jsNopHPMrAlde98shTcdSisiaDqNayMG6/0qutllzeyJjlkG29d3QIVc5DJH86ynY9VAzflfTwMn7ht1o2r8kq3gce5z18RqVeIZz/FGxo2y+GiX69mk7LLB8vsyqBC7I2z8745jE7nA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796648020; c=relaxed/relaxed;
	bh=xB81XYXiuhaT0ajgZ15W7h2GZg1QN5LGmgBIg2YG7p8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type; b=EhSj5fY69650uIe1mycCBCvuq0XFukZt7BJ6vwG+C3NMaxTVhBCvvW29cfyrhdP/+n2BOLD50vkTvXkcbJB2hVPuEC8+X9UNb/tJPvcmer0XnogxQB9eBlKC+UJmqR2+WsjiZBSp76LrGyF/dhVOrZdlUx7E5vbqE0iZd9LTbhHyxNTItomAyMsY2m/CB2Jz85MJ/sK/qVPZoMB8aJT6ZlufZFi9P3/x9Ujy107mrcTTxXZg39U60712gqZgRY+vAun1wou6lSedjAIWeK1oz3rrIucK6M/So9CYcYHfuEiRVCgnVkC2fDExKv0FUTvzXeaBNEyyglQ4GrErlMALTQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdLoKKU; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdLoKKU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjhqS2drVz2xNC
	for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 23:53:40 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B84A40F84;
	Mon,  7 Dec 2026 12:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C741F00936;
	Mon,  7 Dec 2026 12:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648018;
	bh=xB81XYXiuhaT0ajgZ15W7h2GZg1QN5LGmgBIg2YG7p8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bJdLoKKUUD7y1s2YwKucmu/xA/ab/Xcsdossvklq2OiwQwzebt/zyBJXDM7SHhGl9
	 JQRlXWS/pMvamVMpTvJJFX3rRv7F39atm7qubJSix7tjj0TrirO3XslceFPhyfiihJ
	 MI7Z2HSK7kUZSw/lVgSlt2nf+kYNPhRF2c4XrsoGdIIZWn5EPqRJVfkisviVA+8MmN
	 QzNgGxq8O0sKzF9X1dho+IfUATzkfnzO/oSyQV+Ok4w8l1fvelSVr27NF0hTgjkeb6
	 CA9gtlYDQnSbA80lCg5sWNsh8zRVKJFlnYyT88IsKQKUZOE4diEJrV+IZb1DD84yJ0
	 Ioed7nUor6yxw==
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
 openbmc@lists.ozlabs.org, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
In-Reply-To: <20261201113408.342584-1-a.s.protopopov@gmail.com>
References: <20261201113408.342584-1-a.s.protopopov@gmail.com>
Subject: Re: [PATCH] spi: wpcm-fiu: Check the error of the SHM syscon
 lookup
Message-Id: <179640835307.164407.17361306395479120284.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:19:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1132; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FJnUj6x76UuIsFmJ0Ak/sBHzusFzaNTpJwbvuUquiRY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1vhtqjiVzse7g9f7bN0vq+SNzReelbb9qVj/WjUyY
 TVvzd/pHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIdiTDP5vl93sPfHnM9Xb6
 yigZ89VnT0VKbFPy3ff/0fzdG6OsbdgYGY6KG+5rvHzjlG1+4dYH5Rv7xC2Z9ok2Pv/V3786w6e
 6hRMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 11:34:05 +0000, Anton Protopopov wrote:
> spi: wpcm-fiu: Check the error of the SHM syscon lookup

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] spi: wpcm-fiu: Check the error of the SHM syscon lookup
      https://git.kernel.org/broonie/sound/c/91981e43cd70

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


