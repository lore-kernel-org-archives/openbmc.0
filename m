Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99E2606A33D
	for <openbmc@archiver.kernel.org>; Fri,  4 Dec 2026 01:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tR8ymNLc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgYDL5Jftz2yD3;
	Fri, 04 Dec 2026 12:04:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796346258;
	cv=none; b=Gv9m6LkJlcL11cmxD55eqs71IpQfR9Eeev5xaJVQWn4yLFIfsNSHDOKIRtbVWvrVtZwWE4K1Bxlx+j0pkPUqa8FokZSs5gR0/9S1EgZ7NbLPnVJNqTyrWL2CrZYnHnqote7DPdDyMuWPS/Ul8/MimlUKXdA+ANJL2VAdy7eyFOtkoNilQ8RM9hCwueehkXQkXRSzTYQnbHZ2VED75di2ovRJDLdQz7EUKwVV7ChVRc+3E9wK+rxmHic7d+igvSyUxsTg25oS0Ofvu8Ntp8DkzTsCiEbj8EK8ERbk495Chys4Ks/dtZTWhDhMuWhSFfqd2IrlatZSDJwX08MnlAAR8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796346258; c=relaxed/relaxed;
	bh=7slszynAARywQ2T1mlWxHo3SCVYiUdippxGXB9hSwsk=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=dyBABjC1tsh1qvmj2we/WQuXLsWzt2WSl9X0neumWEPejsJ8bru+eifBPFpo/LTWuM59xSTLxFpyrIDYiaEFyCx80cVRboTHkSjTN7Tw/skq4j0jOZ9SkgXZUQuKli+vPXjlaryB4VkZ6jB3G3OBS6WE+b4kEkVVBYsfRJYuzPTTuO+O/qaPc+1j0n0xMX3W6VX1JeAH6DTEIwHVAkbPG6SuWfdg8DYgdpC51mA8IKlHmXnCYQWDnVZneMpNFi4iYxg0vcRs0FfLhWkMbMvtFuZgsF/M74MQQODIUsCCV7aSZ31iJf3hRu4y/HpA6WsN/fnr/qnfhEnhUtQuUqCcYQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tR8ymNLc; dkim-atps=neutral; spf=softfail (client-ip=44.202.169.39; helo=omta040.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tR8ymNLc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=44.202.169.39; helo=omta040.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgYDJ20cmz2xjM
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 12:04:15 +1100 (AEDT)
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id ZCFExD65dOOJnZHhCxc1K4; Fri, 04 Dec 2026 01:02:42 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHhAxTzHcXduOZHhBxyAzL; Fri, 04 Dec 2026 01:02:41 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b121131
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=mYXO3P6C8shg424outsA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=7slszynAARywQ2T1mlWxHo3SCVYiUdippxGXB9hSwsk=; b=tR8ymNLc1g8W3IPCZDD47bfPoz
	GpGlkllq6jVdQQ1yx4z28GM7U+uw66GhBOJzF8Zj4AwfjfyA5RHc50B1ZR+yi+XXSsdcWvVMaowSl
	4Epmtf+TFIWjTsrzsxSkZhilPp4RoE1XQ1PnWzSLZiBMkFokaPTcBnweZfYCcbiejkmxEMfnUmKXg
	OxhciNchQ1zjSiZKj8IgEvmf3sBmKvJg4Wgi2A6Frozy24MgtQaTSIeH/5Fm7qCpOcYNfBKVFgmIm
	OAjKJIeicvLte8XtgVOLQ+3BWqjTc9W92h6J0ApcrGe5F6WqUUJgafuqd6wu3hiFwS9Ugpbm1Gnue
	Ev7O4ukQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47484 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHhA-000000036xQ-0d5U;
	Fri, 04 Dec 2026 06:32:40 +0530
Date: Thu, 3 Dec 2026 17:02:39 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>,
	openbmc@lists.ozlabs.org, linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] watchdog: npcm: Enable clock before checking running
 state in probe
Message-ID: <7111e190-b308-4480-9aa3-e8fff91e9fef@roeck-us.net>
References: <20261203173039.1142495-1-lee@kernel.org>
 <20261203173039.1142495-4-lee@kernel.org>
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
In-Reply-To: <20261203173039.1142495-4-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHhA-000000036xQ-0d5U
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47484
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGm6CBEFk8o+kr/2Bo3kFw8VQo8rLPwQqLu2xrsIkOi0SuA6XSgjIOJsEUW8r4goJXPV2/YnbOeQi3RNldtvnLPnQLI++ULRcbzQeJJu/jpELOeygAQi
 CpI1Eec0OsVCzxbHnaMUW6UFjjNJiKtCfnyq6moOrAZ/76O5yHpMZ3cq1S1Wk/UFW6lNROB4w2EQKzojRI1PupYaMDl5/BktDEPim2VOZstpQ9gJtXVw1wjT
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:30:06PM +0000, Lee Jones wrote:
> npcm_wdt_probe() obtains the watchdog clock via
> devm_clk_get_optional_prepared() and immediately calls
> npcm_is_running(), reading the watchdog register before clk_enable() has
> been invoked.  On platforms with a gated peripheral clock, this causes
> an unclocked MMIO access during probe.
> 
> Enable the clock before calling npcm_is_running(), start the watchdog
> via __npcm_wdt_start() if it is already running (disabling the clock
> otherwise), and disable the clock on subsequent probe error paths if it
> was left enabled.
> 
> Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
> Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter

