Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3458606A31A
	for <openbmc@archiver.kernel.org>; Mon, 21 Dec 2026 22:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=EeeubQPv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtYYz4T6hz30WX;
	Tue, 22 Dec 2026 09:57:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::429"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797893863;
	cv=none; b=Wxrkx3/P0afbkGBRnLXbT+xxnvkzlIW1G+kEW6Tr/ynZp8RyQ7RFpIL7CsMlkYVKi62hIuHLPEBJit7cKDFkaW9ZVIqL6ql0WDBTxD/ZX+C3noFSQhNTgLtr4v3CivmFbQelipEiEglIbWM5rEKANZrZcR0k7YvOUR+9sjo4wXz12JtqcFqaJuu6SNEOW0KnN1msaYLdQPfKXk51WfYK3wuV4SYuO7m15cq8u7X7ZC4PvOP67CkppqHFN3sjkH7Ga9798T7EIWBhvG21kZN7vfH9IeAaX5KksK4L/H/PXR6hIkC5HRi/DwUV1N5Qt3nv8nklMJFvfuX2eLiLIDekMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797893863; c=relaxed/relaxed;
	bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=dPHdcfnhqtSoJ8kH9u4hMzKDi2g7SX3fL9ZLGxpQO+vZHi3AZcklCTRPIlHXFgeZL9/Ggj9wwOxDG7TcthWSuMgVPWjXSIAAIwJH47FW6pMUWG8IyAE5JPZih25YW7ewHfkssO0c5lVJGj2A2ysJHLL7lXysqeB4Zav7Q03UQZfhdz28Oxxcy67HaR7i62J2aGi/M3eAFBMr6qcwQAIbvYOkYujSxH27eQQ0/nPofWPEuYZBMpOIdD+R7WqbSkHU7UVdAV4L8hvNs3o6/xulNw4VQRPuteYQIop7Vnw9Vcdf3snCXKv/Ax/rN/ERaQ5VoHim6g/ht/uDmPydBdkIfA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=EeeubQPv; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=EeeubQPv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com; envelope-from=tan.siewert@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com [IPv6:2a00:1450:4864:20::429])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtYYy2jBdz2yf5
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 09:57:41 +1100 (AEDT)
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso125287f8f.1
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 14:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893858; x=1798498658; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
        b=EeeubQPvVLOD1jAfi1SdR9V39ikc6bO2Ur9k/pAEstEBQ+Gg0670urUSO9FbqH+Ko+
         I36hNLUiPwf3wAN6q5hbf5a3oCm8/BX+99oqksn7ufLodWIwqt5jK0/PcvncZU0dgwwf
         nucPmRox1HWjIUlxW89oIOygGoB5R5uiHrrqUY3sLdp9xmTbJ4DZE8yJhho4WYFZguC8
         dZlNP3GaxS7fXVHA0EA5U6yDb0ocPNoWJN/OsKAd+fOe7X5whxevfVQjgD4XPyZOiKJi
         ymVLXbpItwGXXwUzOhbEt6TkIPE7at78h1wt7Tnki3bM6Ox9mx0ZoBzCQgunC2whO/4b
         sMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893858; x=1798498658;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7xPwiNC0WARUnHg2PfPklFQer2kbLZi+XSSkCuzpBU=;
        b=oDxI3aadg9y0WUKm4tcS5+O3ItL5mXHNuZCAgC6RiyWXJxspM6vya9l7yePTtCLfPT
         6Uk4DQfPmS7YJC6+tU8493EI6ECxfdiYv4qNRvf7QJfC2sBYuqNA/Chb5cv1fqFf1Zx3
         Kj2/tIDoL/fF09YPtjXW5mqiesu3chPX7vemN7qNgPZNqIBLpoPOyoLwjt1yGWFx9d4P
         1sQDAQ/dRfJsLj2aYO9Uf3Tx+g8hZ0hIWiQC6R9bBi8SOCYmCD0d1haWLbe88hxpxMOz
         rd5UY/oUq9jMhQ1pxYik+9dp6uL6AlyMTrF18v2jeQIbS4jXlH6FvvhRWQJnZVLbH/Gc
         WtJQ==
X-Forwarded-Encrypted: i=1; AL+hErFDB59up1opCrQXNqXfv48eyPgd1ogKFGMPpWSvPHwBsvzHuIL5oSmf+gRgp1rVBL0HwgG290ps@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG+CnMKCuVzlEZuqTYc53IgFTcSbTmxMgVeDq2LB/oJpYs5Eb3s
	wWXDI+YVAPWg0vmCIc16tgzdPwxo5u1BWzKdoWhVeci90DY7k+bHY7RniPI7791fDgI=
X-Gm-Gg: AZFdTZexHJs+rmiMPU6bgV0N+a3Ecy/Jibu0K0mPCFc8tzTXTFpDPUATMcCTh9MYQ7f
	JqJxXKh/xzm4wxZV/6Zc+RPdcfgv3PGm5HtyDjZcRVfGgJsW0IrSDtp52ALcJjlTHGssHUGyjzg
	F6cXFY2lsYBffpuyjQbeVJ2Cp9dAGfeasPAj6dfE5Z7BlDYUMvneVphPTVdA97BY9qFDO6f6Vu1
	91a938JtsJWt/N1+6lHJCnnkGXHQQhwTuyU+IkuTul0Tp8IpqLDefxwDrnZNmsDYBYdVdsXdU24
	yQxE9P2Wxzr7iifXEdtGs96GQszfrONwjrJKRrF/vBTdH6UguhKzHKOKYVp5t26I+ZG+1sihaXI
	sVaNdDxbJeJdGlgNxUTKHi3o5rHrzL746b1fa0gVCmBwsBxtbrSyCTwKVhYCN0Dg0JjRcuH+Vl3
	r05sgPCKkZrLcn71q2LJIuFx6OWALm2XUX7PSwE0NlNplCn6EbaBpaJlB07bW4FnYqtlgS/H8nq
	KTWsLds6KdhnIJ4n85KMm6m3JFyRullh2KiJhJiIsOVYMXvt7ZEVmEfgH/T8ndI9IdiwLCNzaVx
	5lAvKFe9BuKI4PJ+0McbIrFgKfNuj5WXTlaj8yNwf5qNxqo7/+57QAmfJCrXZy/GP6SNamN1SYF
	EFCLbZ5o2QvJNIL2yVEbP+ba1qHju
X-Received: by 2002:a05:6000:18a6:b0:4ef:f30f:28e4 with SMTP id ffacd0b85a97d-4f00dc00186mr214666f8f.29.1797893857535;
        Mon, 21 Dec 2026 14:57:37 -0800 (PST)
Received: from ?IPV6:2a01:599:840:8f3d:afac:ae99:bc64:4585? ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm16810515f8f.5.2026.12.21.14.57.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:57:37 -0800 (PST)
Message-ID: <d076f7c8-2192-4d8d-847b-21fe070b8848@9elements.com>
Date: Mon, 21 Dec 2026 23:57:36 +0100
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
To: William A Kennington III <william@wkennington.com>,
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
 <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <e7a2a558-9dcd-4f51-948d-1fbc41c4dd9d@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 11:49 PM, William A Kennington III wrote:
> On 12/21/26 8:39 AM, Tan Siewert wrote:
>> On 12/21/26 9:00 AM, William A. Kennington III wrote:
>>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>>       eMMC check before FMC50[1]).
>>
>> I saw that myself while working on the AST2600 code. I do have a fix 
>> for it in my local branch but never pushed it. Given that there is a 
>> fix from ASPEED I'd rather like to have them to push it to u-boot.
> 
> Should I just send an RFC version of the series anyway? I'd rather this 
> just have more eyeballs looking at it now so we can get closer to 
> upstreaming all of the needed patches to run on real hardware. 
> Regardless I'll start sending patches from my end if there is anything 
> they missed.
> 
> I'd like to do whatever I can to help them get the rest of these bits 
> upstream.

Sure thing! I'd be happy to take a look on it. Just don't expect me to 
reply to it until starting next year as I'll leave for 40C3 in a few days.

> 
>>
>> (also, lol that there's an "aspeed,ast2600-sdram-edac" node but 
>> without a driver)
> There is a driver in their tree https://github.com/AspeedTech-BMC/linux/ 
> blob/25e2ef661b21360687715f5523cfe826776cde84/drivers/edac/ 
> aspeed_edac.c#L378

That's Linux ^^'

We also have an upstream driver in Linux, but not in U-Boot AFAICR.

>>
>>>
>>> Are there plans to upstream any of these to mainline U-Boot? If not,
>>> would you be open to us helping upstream the fixes (either new patches
>>> for the SCU_HWSTRAP1 bug or forwarding existing SDK commits with
>>> original authorship and Signed-off-by preserved)?
>>
>> I don't know about ASPEED's plans, but from my side my team and I were 
>> looking into reworking the AST2500 and 2600 code and upstream it.
>> I can't say much about it yet because of time constraints.
> 
> Same, I'm urgently trying to get all of our platforms off various 
> branches from 2019 / 2021 / 2023 and working on HEAD ports for all of 
> them so we can get upstreaming in order for any unique needs we have.

The more we can get away from old crusty downstream forks, the more I 
get happy :D

Tan

