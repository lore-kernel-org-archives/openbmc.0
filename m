Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9057606A31A
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 22:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl96456Nwz30Cj;
	Thu, 10 Dec 2026 09:11:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796821923;
	cv=none; b=a/+ZEhmayO8BHx7vgwVJ4S9qoalcICZqixcAcuJYUeNct1VfN8/y4YcNXP15+UsQJSn6xEXeqsQ7bF0v1DT13hownes2vetKEWDOBMe4DT/rdnR5dt+jAFxPLR17+KRU5gfsIZt6CO3smlo7JK8HxlKQWk38V30pvmNgpqAeM7dJ9c8obvTL9XBNreesWQUB523+Zn2lQTMSXNGH2w4zHpLYDJrpr0vlBd9JtJdz5vw7XCWx+0ERiux9n25Jq6GEGOLJOE0pJoS38yWYJAvuDcybMNR32opT7FfCKTw+f2e0JR99rGjXXwR72O0wo8d3sjfrgYz90Lz1Wm8kOUKB8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796821923; c=relaxed/relaxed;
	bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=De9EDvck7uE8NQFJNxeiAYEfvQj705u5pybNjnhlLCqJx1g9AI+Anw5wVX5LYw4pZIo/dVHFr+0iWa7l7V/nnEN1JWqIoIZGbFoC51IDLXy2/dcXuvmI1Y7ezdeWrGJu7UG4G9hAtLo7Kx9XB06WK18peacgdZL1qtvF77REfVR11p+n/sCKys5q7gla7rr9nE416tiJiK14We5/g7jH/ZZzkeVU6z1p2clb/hMRrFC7Tr5oN2Z5ddqjemNteTTLZs4RI83I7/YoeaKw9jGSPR8KzQLDZ+bWnpA3qRXamC8Lr3CJYQBJXa66TTyOZJQWBU9aviSf731aTwoUnMWXAQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net; dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org) smtp.mailfrom=minyard.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=BEbPgV3u;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=minyard.net (client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org)
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com [IPv6:2607:f8b0:4864:20::c2d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkx7k2hn7z2xNT
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 00:12:02 +1100 (AEDT)
Received: by mail-oo1-xc2d.google.com with SMTP id 006d021491bc7-71ac9e15640so809860eaf.3
        for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821920; x=1797426720; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=BEbPgV3u/TiUPcvcaPoJlvqRJb0LTLkhtY2fIoV9yzxUEk7q5Bwydixwp7gnZHbmby
         KOfakCJsnkwjInkmCu2zCDsJHDUrs0WJQg3FCtRkpxGl/VIBBalAaU5WyPaJprCmpWpd
         wz55nSy+wNRJ/FKmFhdMTyxvHn+pUmqzKT5EMFryECoFV0hJl1uYJdd/cOlAxL/5GJgW
         pDZCJ6RrT694xQM7VStDpeUuY3P7wBfwl+efhgxU37HdRtPCBncP7kU9ehiVYhA3rio2
         vvfWzNG/3yDTHstAHs9AqUb1QvnkE+IL9CJwLIeovyV0vPRv1xTZd732KTCGLOMWkand
         Wf5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821920; x=1797426720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57Zu9zkZPiJHS3lV+TyFiWj51Op+0TmbcivYJa59mJY=;
        b=SneaR9oayjEbVW6Z0snQTMi66CaF+B17zluqs7jGCp+CuyPShjEqCwxDLVTJT/JdIZ
         GB282LGZdGzRakEsq7srcdkyIKQHWnFBUj3ZONiUzFbJcAtcuLZiTJasJEDD2LCisEjI
         f+xRyfgrHVH7O5bm1hthFxx+lukxXv1rTBzSbM7ZQ2vdtLwaftnX/npvMBgH9tR9WSKD
         FcNyVDfEagjS/Bp0OXyNqBGLcvlVRmeUKYbfjnT8sELRzsA91zuO+ghYejiEglSzSWXD
         r1GgnlIgMM7mhBjyJdMalqLe91bgAhHhdA5Or++2IAMTWExPmFQZle4J9pEtnCa7tCTw
         o54Q==
X-Forwarded-Encrypted: i=1; AL+hErEjldGALSY/OHdvbn9V/5NVdO5wex2v5II8yU6Hbj9cfn8tdMVVIRdAwGSFjtni+HReaGA/Y2l+@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/iFUrmEbrt27f+z1m3EhGmhTyw2d1L4Ojyc+LMX5MZlcWsP/yG
	cLWRwSH3M9QlTL7XU2mvlAc0Kn02nlTLwE2vMsrnJac2TxIIEl7sPkyh7nT6sj5mkJI=
X-Gm-Gg: AZFdTZc/AvHZibnTL9VfOgUFzd7ZI9fzrubL9JYrRY9Old2h6FaHVS6nJeQxmLqQave
	QTZ6SKXKVCFvP5EQbP6dDV0Gb1iaQZpdjJjfDF8AlkX9tjwHJDgg8Rv333tBNAJ/IhopO16yEa4
	M4rhcyeY8D0b3XjUbqTdY+/MEsoF2UVO74ngt2CHQY1g7x7Th9/Y2vdCOEWsnhmyd9s4Zt1aRB6
	a4Mnleyp2Hzaq3+7uN6C9e9raBb0sGRv3enVJ2I+3cG9gU9MhLBnnYVvvYa254vsmY1e09rtNHp
	cw/bJZTWTK/eNjhzZrEWqcpbJcwFGFRLci4dY2KfYK80+qPO3o2Z/babNEgOV3yqw70t7uwOMML
	eSZiBaHi4/0YTfbGOgiqmrs5qk+sVeYX63/Z85iX0pxpt770sgm7CKrlpan6Biv5tv+ZF7WLhZ6
	zjMHAAlsCV1/Ty9kiCBKaGs0ArOLoSL0+xRHCFAWEkPJD94l9U3LOYJU11+PJICt31PL7dsBMYW
	uAvBk6iQXK0CdHfiw257TbuaDSpHVepz1gayny43ez79K8MhmFvD/cNxnQ8ITKBrG8KIZCUraWC
	z5dTmc/LvhpI9+W6sNOIMrmvfQorEkxyLTOpd+d5bcbWelXgs+pjDBOlRHzlDX9ZW6puW8ec5s0
	+2gaZL8LbgtC1LkxfrBZMxtvQKf/MFgkKrOVf8xSTmu5WSbeD+2Q4z68PnHekM4Kiyp3OqQ==
X-Received: by 2002:a05:6820:619:b0:71a:fb0f:8148 with SMTP id 006d021491bc7-71c29b7f39amr1977502eaf.51.1796821919696;
        Wed, 09 Dec 2026 05:11:59 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ace1038sm2509765eaf.14.2026.12.09.05.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:11:58 -0800 (PST)
Date: Wed, 9 Dec 2026 07:11:53 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Message-ID: <axlTmV9bRZ2UBqN2@mail.minyard.net>
Reply-To: corey@minyard.net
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:23:59PM +0000, William A. Kennington III wrote:
> This series fixes probe, remove, and unbind handling in the BMC-side KCS
> drivers. The problems were found while making it possible to unbind the
> NPCM KCS device at runtime and have the hardware stay quiet afterwards.
> 
> Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
> shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
> failed client add_device() leaves the device on kcs_bmc_devices with
> earlier clients still registered against memory that devres then frees.
> 
> Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
> kcs_bmc_add_device() fails, including the OBE polling timer.
> 
> Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
> KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
> on teardown, and frees the shared IRQ in remove() instead of leaving it
> to devres.
> 
> Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
> frees the client state right after misc_deregister(), which does not
> wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
> across an unbind keeps operating on freed memory. The state is now
> refcounted, and file operations return -ENODEV once the device is gone.

These all look ok to me.  I'm not sure about patch 5.  But I want the
users of this code to comment before I go forward with it.

-corey

> 
> Testing: the series builds with W=1 on arm64 with both device drivers
> and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
> (v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
> npcm7xx-lpc-bpc. On that board we verified:
> - Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
>   unbind/rebind.
> - Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
>   KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
>   KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
>   SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
>   while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
>   activity when the host attempts KCS transfers while unbound.
> - kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
>   signal-interrupted blocking read(), ioctls and close/reopen, unbind
>   while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
>   blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
>   return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
>   and 20 concurrent close()/unbind + rebind race cycles (run both under
>   live host KCS traffic and while quiescent) with zero kernel warnings.
> 
> An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
> board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
> Aspeed hardware would be appreciated.
> 
> Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
> 0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
> syscon regmap range. That predates this series and needs a separate
> devicetree fix.
> 
> William A. Kennington III (5):
>   ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
>   ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
>   ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
>     failure
>   ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
>   ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
> 
>  drivers/char/ipmi/kcs_bmc.c           |  14 ++-
>  drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  drivers/char/ipmi/kcs_bmc_device.h    |   1 +
>  drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
>  5 files changed, 234 insertions(+), 54 deletions(-)
> 
> 
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 

