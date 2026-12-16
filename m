Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06CB7606A322
	for <openbmc@archiver.kernel.org>; Wed, 16 Dec 2026 14:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V0QxxmWh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqGrp4QP8z3cl0;
	Thu, 17 Dec 2026 01:44:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797432250;
	cv=none; b=jr8pCVkiGGn01Sx2qWc4QP0kYtPBxePhvilUW1Vui4lmmvM6yKD4WvV9d3mvYbEGChxdGFH9rYTOiwowppr30ddvzW+OjYGv/OZyD23QkVLMkzp4Xy1wogCly644WcdtatYpW39TiCJEWx+3BoNbxPnM3yVgQEGQkR70fCpppSAHCvKnXBIC2oqaFf+QiSCbyzC5Ssy+TCOfJmtviwxbalLzb1RfdlpNKPt6ll0OcfMjKcH55dw2jRV+hYhONUtgFPnRzRDjgVdjUsCphXkaqKIMC2bhAFm54Pess7k8ykrLnL0bzH96fL4p6mqVjuukCicKXwjBgXRL3QVn7uBr3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797432250; c=relaxed/relaxed;
	bh=+VkEifF6Tsb6HeGjU2xiHk/9dvMV+MDUuUyB6i8aClY=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=d9Ef4CTAw0JGizfXeH73VT8I/S0IoRsrRfvdZ+MpCvRteOd15AIK1VXjHj2s2mUbZEwvX1RK9K9eOefouMAuyjk/MURj5qxhc79/djQwRmALRWft2NExPpJvWj0KPsa/VDruO4OItwfhRTAUkyxllbCZTqyU5sz174DGE4gexrNas0txV1IRMqSig4Sat7Ij3jRWjzhfhsu2i89u5mivg+nKB6nirAN3QEJTFGA+fU0Y5P+9ej5r+cjKkYnDytZa6GiJ7WuyM1e+zZEiXkAtb4YXdhe/k4L6HmWjVvydSj2t5DgoNNu0yb8lRXB5cYep0hyOWAmzkoMf1h3k9o7eHQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net; dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V0QxxmWh; dkim-atps=neutral; spf=softfail (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org) smtp.mailfrom=roeck-us.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V0QxxmWh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=softfail (domain owner discourages use of this host) smtp.mailfrom=roeck-us.net (client-ip=44.202.169.37; helo=omta038.useast.a.cloudfilter.net; envelope-from=linux@roeck-us.net; receiver=lists.ozlabs.org)
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqGrm1qv4z3chy
	for <openbmc@lists.ozlabs.org>; Thu, 17 Dec 2026 01:44:06 +1100 (AEDT)
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id dmkqxwUYqV16IdqDBxxNXs; Wed, 16 Dec 2026 14:42:33 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqDAxBwual0cZdqDBx2tg5; Wed, 16 Dec 2026 14:42:33 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b22a359
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=N54-gffFAAAA:8 a=pGLkceISAAAA:8 a=LrAwFbGsVjm955D87roA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+VkEifF6Tsb6HeGjU2xiHk/9dvMV+MDUuUyB6i8aClY=; b=V0QxxmWhrdb3OkNZVXYRTqjTEj
	UoQ+PaM6aVm8sQ06lOqDKJzV9bYEp5GG6HngQZhb/cK7T576sp66TdJMqkeIqLZTTOhKSaaSVOwSP
	up35ixX+vFHbEgn4EmxB5qR5yuHgAmMxEyvplG2FXGM+oSV9AHHdD1urF6EnI29BGnUaefnzRYR0Y
	ddP4avNLAAYMzs801NBQEoTj+XJDp+JGya0HjdONHfNLuhaa0YZu5BMa8U3P8Nb4oqYr2AJWJsC/5
	CjXMfmWpVUK/Vy88LYi6H5arRx7UKF/SIZ6TESGe4j0LDAki/kvAkSYSvXbf1f9dvFbs6NRqlmXpG
	hCbUpNjg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40278 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqD8-00000002U4W-3Uem;
	Wed, 16 Dec 2026 20:12:30 +0530
Date: Wed, 16 Dec 2026 06:42:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent
 IRQ names
Message-ID: <be40bc79-18a1-4167-bf38-9a2afeebda55@roeck-us.net>
References: <cover.1797287344.git.bvanassche@acm.org>
 <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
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
In-Reply-To: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqD8-00000002U4W-3Uem
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40278
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNtYx/Wr30mT86xeZEgzFSInxrGcv3pxuQS9d9gtkGFJ59BqiWphS35snokT3+PLpelXwlCCdXZ7vHfwhAT+asQorslxdVf6GlUbX2BTiH+B2f9p6+fw
 NYjd7oB/Ak6ibSInga1FsfjLp0dKbP3VpLIs5f5PIfpg4YRNXJOxosNTNYw9dyefrtec9vSdZe/IllMEs6R5/3SSYvZU8rKtSSI+yAKzeiUJBpb2sdYNrcgZ
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:33:42PM -0800, Bart Van Assche wrote:
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
> 
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
> 
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
> 
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Applied.

Thanks,
Guenter

