Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5190D606A31D
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 14:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2f/2dqWW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGsX5q8Wz3cnt;
	Thu, 17 Dec 2026 01:44:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432288;
	cv=none; b=LRKX9WGT9IOP66s2pVIoqaGt04yldgdUnbEM/1PKDvxlD9w+WHqLjnIhecwgaP07uYt6+ab6IZwbOm54LR2vXcenlzv7N3xcSzBsuxaDpfavWVZuhlqki1y45kEDsufO918wiD58DEUeI+ZKXQeE9e1/SMjiYt6ZuCU71IhLftJFG3cUizFlOg0f5YjGudagiq2dOmNNSV827PcDnqzbDwxlENoS30s/9WrNMq6GLJ/DTyqIkD3CZLSGw7PPOoRHabqnT1iOkAhR2IDbXPFTSFkzdzCDXZRQLlI/YCWGNrmkxSDdM+dhwsbHrpFciL0+X9yXcZSp4awI3cv06u7dTg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432288; c=relaxed/relaxed;
	bh=wRDqVHOsEyekBB5VlrIi7NSaAXQXyB6f8qUhkDjnGlg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=W2ZtPfuOyNYTg+/lTe6Y4Pb62LPzhXjvsOx2FP7kooIZ/xfNmlOzLKtRXQlwfg41svisGjbfpVZA7Y6AotF9cjBOfX+wJo/doZjIX/HzpHtrp6DGWSmEoEvxup6JjuIqg8vFXaulWDlXPw/jNklPmkZBqKFVIKgApe/U30w2ORfsqRQSPAuWFtigLxinGOIB15LhVZsIqR37sWOh6vJw6FhMHjxQMgeCS7bf4ywt45KLn0oUUK7eD9zxoODIizVtY5WhXiAslGrTxcyyIXVasR0JynXSkWZr6BDJhObgwZqbCU7w9npgqG0MWYLKRObtcm2mIlC8xLiIjskiHxlH3A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2f/2dqWW; dkim-atps=neutral; spf=softfail (client-ip=35.89.44.37; helo=omta38.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2f/2dqWW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=35.89.44.37; helo=omta38.uswest2.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGsW64Vhz3ck3
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 01:44:47 +1100 (AEDT)
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id doLxxwIVlVK9UdqDsx4ZUP; Wed, 16 Dec 2026 14:43:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqDqxEjJKdTimdqDqxkao7; Wed, 16 Dec 2026 14:43:15 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b22a383
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=N54-gffFAAAA:8
 a=pGLkceISAAAA:8 a=gE7vlNVZDZ4FHDQinrMA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wRDqVHOsEyekBB5VlrIi7NSaAXQXyB6f8qUhkDjnGlg=; b=2f/2dqWWTZcZdH25e4W0a+Uwit
	kXtlqSj2I2wLv9G2lRLcV8rJK6gzSfH8XkxdTT14gA+Bo4+JpzzKYw+MV5ninDH2JC5K/Vr0DU6K3
	uurwTdSbL4UUxeDv7DAY7P5nSvKimPItlFgUS0Yg5FuyoX3EH1gya0LmuM8Q8vSRyVXvO/L2pUi5g
	IT3li9PtHXXYJ8dmjls9jtSMPXQUg7WDTWyA6qiXz4Es8fIH0Gs9DjxieXPWa/LoX4kGz0On+9CW+
	j5ZEYuGYk9WbnMHVtPFruumeQ1KcIe7xamQ3Ysu/VtwrpdHMwdEUev7NUhiLEdZBuSvXAX4dCnHaV
	uRE1uK8Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39910 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqDo-00000002UQw-24D6;
	Wed, 16 Dec 2026 20:13:12 +0530
Date: Wed, 16 Dec 2026 06:43:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org
Subject: Re: [PATCH v2 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt
 reads in npcm7xx_read_fan
Message-ID: <598c65f8-d50e-45ea-a22d-178e3bc1d851@roeck-us.net>
References: <cover.1797287344.git.bvanassche@acm.org>
 <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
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
In-Reply-To: <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqDo-00000002UQw-24D6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39910
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBHdktmUPUaPqvPv54vVXfrZ1FMRCrha9sDE++VBErfDMyqOq9wpX1ERBmBFCHiofEX5NVELVGVu7+6rrR8z8gXD0OmjWesTcFNm0rGL94wYStEdWNXP
 46sJOJTlAXaJxQXjKK01w9D8AZ3QUsJhz/P3Shixq+Wl35yJOJ1H69K9uqMZOyksvRH0Su69Zgbtqy8HkRQcmt5bb1UrXc2vLqEYq0cjDTOyS3w8SJOrwj/n
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:33:43PM -0800, Bart Van Assche wrote:
> npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
> without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
> fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
> between the > 0 check and the division in npcm7xx_read_fan(), causing a
> division by zero. Similarly, a concurrent update from zero to non-zero
> between the <= 0 check and return can cause npcm7xx_read_fan() to
> return a positive value instead of 0.
> 
> Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
> npcm7xx_read_fan() and compute the RPM using a single assignment.
> 
> The race was found by code inspection and has not been reproduced.
> 
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Applied.

Thanks,
Guenter

