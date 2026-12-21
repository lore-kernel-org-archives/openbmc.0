Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347BB606A31A
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 22:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q9yxtaWc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYNs6TCWz2ySk;
	Tue, 22 Dec 2026 09:49:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1230"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893389;
	cv=none; b=XwQ3mFjeTu60lVYAzh5xdJqErttHuNPljsQlZQ8C7E1FM77/FkS09ahP3TEa0IS+MTFPd3F1sfMr/Z6gYW4Gulc2YQvAZ0KJ0m9DUlU7L09eifHsX6UUe8RXdBjFsDgcWJ4sNu4B7UAsSrHpnlyvFlalUurvrJuAUO9wfVcQ3vbgitE1itGnG+GCRGifzJwQdEoH8SvF3VSNhtt7+nBzVCMFFLmfyHgSArxjdizCzu7qv+HGyhWGmTFG7uT7hTorkE/YUhvpnM2LSVpMUGo3ERL3wgsrlmYWuUlWWwyB5ebR0bBYkhIjJz1MbJBVLLPfYmLMmva75tpVGfss5vl5uw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893389; c=relaxed/relaxed;
	bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=ey+wKznRMHDyiNUj7W1/UNpe8Fe43GBlJ7LX6ZfnDH3zWBQh7QQgIwZGXxmi6q9jSdG64c4/+EXh/i11mN/jFAy/onKxs7La5UVU4nfuIlebv69FuVX3E9vitUGRPvmkQhAjt8Xb2yR1E7Fhr/eJqtWHeLk9tmqus24jFXyoAFZYGFovV1E2+w+8b0ucRz0zXmRkhuchzR0/6USW2B3tMlf8K9Mm3ykkiwmTzfsheh4k05RwFPbJhK1B7zKYXnQCYd6ICNzcVWJnfZsJwyay4ow85VRT8v9QN+hyPcgkxRzWq+Unot5d2lGwgdzXwF204RkuNhcr+LCHkY1DcYR2zA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q9yxtaWc; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q9yxtaWc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com [IPv6:2607:f8b0:4864:20::1230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYNr3X0wz2yRZ
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 09:49:47 +1100 (AEDT)
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-15ea896ddc8so281655c88.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 14:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797893385; x=1798498185; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
        b=Q9yxtaWcg5hDexEarJsRysb9iFd0R960G0y04Idrt6+MSRTOteHa0zu/UK70TwFTf8
         9snbK3B1ZaSHhvLFux/Q7Rjcy7EGlLt0D40LHfJh/fAzxyh5IF+OvUGxPcMQQ396Axqp
         oPuRReIzA1SlHveXOu1t+CZ89faKXbmV6YZ+Q1W84ozz7EO8QAfx7Mk2CkLZUQlbItLP
         ua9pxIDq3l/ozpFyXFGjvZRUNc+fHHOsKHCDS/BQ2tLvj+Pz2CNF8m6z79WK/wpkqYZK
         1MN8PstB2rrlXl72O2uUPQeognHsab7Yu0DGTl8fJiju/w+ZPvrMT3gYp4Ocg91NHldZ
         CWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893385; x=1798498185;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oiZq5TxaaaIQ2uVYdQO4jCz49NtYhhGeRAwFi13hPw=;
        b=hrTLjj3RhygWUOd4ZP70cXaqjXapNqmVUQ6Knq5CcGC7EqPoLiVOREXZUVPAcPh2zA
         iPf664w0jWkCwoa1w11a872+XiTYGhZALebVPsibgnfEgotI7auePC/50MDcI8d9mcpg
         srpeFnXCm7lkhB2ii3F6fiYq+mxwK6gVwVgjVDlzJ97aWpllEL9/XZYNU10qL+0/bpHE
         f0OhgacY2OQyWd17eySEHVL5kLgRj1tlIYaWKy+9VXBz5UZScEwl81ariV+SbaaVwpmy
         Wr/8AIYF1ZbCV5iMkGEROLtT/kBE//CtNieqXDkYCr0Au9P0/X5AQtdtogliDd6MYbs+
         JGiw==
X-Forwarded-Encrypted: i=1; AL+hErG9CAb4QGcuMf8STntHstwMXy9xei3N2RX4j7Urvyixr297MYN/JtAhVzsvErjrSd/4qO5G19GN@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHIVyPcpJioyu4xrCytBh9C1Ki7nm++qPrMPuIt+owOtJ32rBVR
	4gATcgT757QhXDBM9oqCPPClFqEkmQCeOhonFX/t6M6Spxj+J5cOzHHW2MhKXPlRNcU=
X-Gm-Gg: AZFdTZdRmhQEBT7sev6u/rE4Q9pt7IFbTMdEUJOMKGGb8MM33NQ0jhNbAarYnjNn0yj
	x2eZ7+9afleMAQ1+OwgeZ1+n7XiMJS813mxod+I+F/9fdlKQ5eb/kdwuz9IMiZvvkJt2hgWXaMk
	BfkTBduy3dYBnsgzoqBBbWQVM4ao4PNzdzQUYs74nKOgTrPlcPN/etAZm1ubUY6xcgJo2vQDOCF
	p0ipXKdeebXa5RFjXlo+hanEnCoC4gkIp6Lfoliai/xQKzKxNWlcb9NssmriRoTsnnDAZFzNMxq
	k8OAk2gHMTqhHDC2o3CGubgfQm9m577iOa3kihSB0gNJ0HBTf90spnAmz9y+EpcsUFz8MUcXn2+
	X9HdUO/IXbrr4qW6dpKppDGEsO/0Ge2j41bXiTH6dsjDpDuReAAToVX6/dCAkYU5ZLyM+0eEe2u
	CjeM+tZMNdOj3T1/s7Y4k+mm6q6qGPYcUUR7GxD8EZc+k0c02C29fI5BNSnpakaZU9mzRLR+/bp
	v/bJ3lQlXP3uWKiL8IAfw/0yZuXLjYcS5+mJHMANP32L4nC5yYJj7S2edZAgGIRq51DYiOmvjjt
	HeBxtzEZQR3feBluHJdwXZVib67V3D+ryP4rFeOcyFyPkfJsN5rL1smSGAaZcAnhph4TOrU6SSb
	qj6M3Wp5UnjozZ0cLRZxIje2RYvRvTqLsSSTGfV+VaiFaK6U5lfaC6+ZqClGY23WwA8F5ue5B9D
	vNHc7fLkaS87BAoALdQXk+9o/WYQ==
X-Received: by 2002:a05:7022:b150:20b0:1c4:b62b:d6df with SMTP id a92af1059eb24-1c9b893f53cmr55350c88.31.1797893384540;
        Mon, 21 Dec 2026 14:49:44 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm26659023c88.13.2026.12.21.14.49.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:49:44 -0800 (PST)
Message-ID: <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
Date: Mon, 21 Dec 2026 14:49:42 -0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: Plans to upstream remaining AST2600 fixes from
 AspeedTech-BMC/u-boot?
To: Tan Siewert <tan.siewert@9elements.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>, openbmc@lists.ozlabs.org,
 u-boot@lists.u-boot-project.org
References: <20261221080011.3505787-1-william@wkennington.com>
 <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <2a4cf99a-044f-4b2c-af35-d7747ce113a1@9elements.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 8:39 AM, Tan Siewert wrote:

> Hi William,
>
> I reply as one of the owners of openbmc/u-boot.
>
> On 12/21/26 9:00 AM, William A. Kennington III wrote:
>> Hi Chia-Wei, Ryan, Joel, and Andrew,
>>
>> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
>> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
>> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
>> drivers are already upstream, but a few early init and SDRAM deltas are
>> still only in the SDK tree:
>>
>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>       eMMC check before FMC50[1]).
>
> I saw that myself while working on the AST2600 code. I do have a fix 
> for it in my local branch but never pushed it. Given that there is a 
> fix from ASPEED I'd rather like to have them to push it to u-boot.

Should I just send an RFC version of the series anyway? I'd rather this 
just have more eyeballs looking at it now so we can get closer to 
upstreaming all of the needed patches to run on real hardware. 
Regardless I'll start sending patches from my end if there is anything 
they missed.

I'd like to do whatever I can to help them get the rest of these bits 
upstream.

>
>>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 
>> 0f45281acf,
>>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M 
>> reset
>>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>>       write protection, and USB port B device mode/PHY clock).
>
> Some of these like the A3 UART1 Routing erratum or disabling the debug 
> paths for A1 and A2 should, IMO, not be in ASM code. I'll look into it 
> and send appropriate fixes after the holidays.
Thanks, this would be helpful.
>
>>
>> 2. drivers/ram/aspeed/sdram_ast2600.c:
>>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>>       req_high_pri_ctrl, and regs->config).
https://github.com/AspeedTech-BMC/u-boot/commit/ffdd5528a0
>>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.
https://github.com/AspeedTech-BMC/u-boot/commit/fc48a99735
>
> For the future please also say from which tree you have the commit 
> hashes. This email involves three trees (one of which I don't check 
> regularly)...

My bad, I should have just linked the changes

>
> (also, lol that there's an "aspeed,ast2600-sdram-edac" node but 
> without a driver)
There is a driver in their tree 
https://github.com/AspeedTech-BMC/linux/blob/25e2ef661b21360687715f5523cfe826776cde84/drivers/edac/aspeed_edac.c#L378 

>
>>
>> Are there plans to upstream any of these to mainline U-Boot? If not,
>> would you be open to us helping upstream the fixes (either new patches
>> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
>> original authorship and Signed-off-by preserved)?
>
> I don't know about ASPEED's plans, but from my side my team and I were 
> looking into reworking the AST2500 and 2600 code and upstream it.
> I can't say much about it yet because of time constraints.

Same, I'm urgently trying to get all of our platforms off various 
branches from 2019 / 2021 / 2023 and working on HEAD ports for all of 
them so we can get upstreaming in order for any unique needs we have.

>
> Cheers,
> Tan
>
> (ps: I've replaced u-boot at lists dot denx dot de with the new list 
> address)

