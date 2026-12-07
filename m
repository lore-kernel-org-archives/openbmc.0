Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37446606A31D
	for <openbmc@archiver.kernel.org>; Mon,  7 Dec 2026 10:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl9kzY+p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjdw25St0z2y7r;
	Mon, 07 Dec 2026 21:42:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796640146;
	cv=none; b=i9Qh6J3qJdpk4WxUONT0qd0JVdTmJVArddNYCiMWl50AHWCKL7xQfSJr4M6rbHSIyJpNa3GggU5phPZ+lGztuyiecbvLGLx07Jek+5vWwvFRhMYbDgQ5ScwHUWp8UN6FphTrYtmGml5PEW8uhbCHFVh2T6ItdtobWRMCvyHR40FKxL6XPD3nmDg3TcEBEVwjnl4UPckHJPCOoGoIeuqbor9qUVPx5c9fCBka74Y+R7NUMdZZSZnRt2ccGSCYMN8+WziUYC6U8+/sqohQ10pVLXGXSRzLqIE0rfCjiKWiWcSe/c0cbpefbmuJ5zm+7iuMmiJbkRK6r5v6GOK4PsBP4g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796640146; c=relaxed/relaxed;
	bh=+n76FaFUBlO0M3qD13yvqV1PBqmvVWXdpmtruEQaLn0=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=kJ2Z2zUeLncDoxBoavUXcXwCDjVsAxa5asffhnnrWdEhQ6MOpHpHRe/v43P0vGrLGv82oCL/NEDMbTm0o8s1anlgkYvl56GeARDPKzaW3vGG9KyU5xAAkkrpZ2FP0wfe+C1WQzdxsMk5jaFXxpcheAWYqIT//9ZaEqw3F+mdDtgCjSKid8wwtpIYfQD5ZAgFNRyFL7zpyrUpyYJUZNipWHUvpcxEbTJn80sWFnhOoM+PHWzEtI8/XgfVVoGm1YzedpnZuQ+K0HL67fL5Jz/5ZT2cZRMncwk2LFii8CAjuGL+LZVEZziFUMYLvAX+3N/L7U0pgjwyABJ2Zd8D6yPBcQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl9kzY+p; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl9kzY+p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=lee@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjdw16FVbz2xLq
	for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 21:42:25 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07B1141460;
	Mon,  7 Dec 2026 10:42:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983681F00A18;
	Mon,  7 Dec 2026 10:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640143;
	bh=+n76FaFUBlO0M3qD13yvqV1PBqmvVWXdpmtruEQaLn0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sl9kzY+pJUXkl3luNQW1rOKB6Bcyh47yXSJfiE4wkY9qEDfm1i5yvG+pVUGYIPLsR
	 07mLMk4XKaSRFWZnYIoigkEK/X5FDyRb2m8S3e+cfzzx68GL+D9i+DP/bp8wmAXxub
	 csYFtezkab6SwO4sF4i8wltg9tvm+U6VF7wSMTgCMSgSEYopXDtDNxvCu7pRcuwbHn
	 Nq3vsjZvevfMnq6vPYxaAGmFH122l1F2VC7J1Qek0amoDnEWEXHtAVpg5tgVJ/Ma7W
	 /PEjCEwFA3VL6w1aVfNN2KUsQZ5Ihwkc36RTrfiZo03tqElrUXQJKXSR/vPXHGMrgB
	 PsMYMe2239Unw==
Date: Mon, 7 Dec 2026 10:42:16 +0000
From: Lee Jones <lee@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Aaron Plattner <aplattner@nvidia.com>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Al Stone <al.stone@linaro.org>, Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>, Fu Wei <fu.wei@linaro.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-watchdog@vger.kernel.org,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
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
Subject: Re: [PATCH 0/6] watchdog: Fix High issues reported by Sashiko
Message-ID: <20261207104216.GF12361@kernel.org>
References: <20261203173039.1142495-1-lee@kernel.org>
 <e6d3eee3-dca0-4927-80ab-065c9cbb614b@roeck-us.net>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e6d3eee3-dca0-4927-80ab-065c9cbb614b@roeck-us.net>
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026, Guenter Roeck wrote:

> Hi Lee,
> 
> On 12/3/26 09:30, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> ...
> > Lee Jones (6):
> >    watchdog: da9063: Stop ping worker on system suspend
> >    watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
> >      resume
> >    watchdog: npcm: Enable clock before checking running state in probe
> 
> Applied
> 
> >    watchdog: sbsa: Evaluate MediaTek WS0 workaround after IRQ fallback
> 
> Applied
> 
> >    watchdog: octeon-wdt: Serialise countdown and IRQ state with raw
> >      spinlock
> >    watchdog: rzv2h: Avoid 32-bit overflow in max_hw_heartbeat_ms
> >      calculation
> 
> Applied
> 
> The others (#1, #2, and #5) have Sashiko review feedback which we'll either
> have to address or declare to be inconsequential.

I'll take a look.  Thank you.

-- 
Lee Jones

