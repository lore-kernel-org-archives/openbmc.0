Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9169D606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tipJljNA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtlKj4D5Mz30Yb;
	Tue, 22 Dec 2026 17:17:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797920265;
	cv=none; b=lKk/mDH9UrGKBaADN+UnK+Ppx5nqS7kM1tm9LIoBZP8ZjktS17E/sbSYIKfXz1vFTVOidfeywZZF3RsrI5f0MSZc7yNXzlIV9E6SK2VF0k4BxA9iGw8ImuBGNEALdeTBW7ECMpQdtT1ZA7KFFnKXGPreDSj1+lGvhrqRvzRRVRfpvhl8xF8coMPh5ybb8fyXk8E1BbNOu5m0Z+6x+dLprFgYNNW+4DWed/NWnEP8+hpOrskI+IBYytembVdZy35OYTEXJufJZgNwRnWuMQkBtgz2pcsQzFQq0siRU78i5hOVY8116y6Nd5At0h4VNj8QfPD4Ly9Tr4gTNibGyfKWbg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797920265; c=relaxed/relaxed;
	bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=bSkuDReeBp2ua3maJRmOJn3M7v5HHppKa8CYzYJDUD/JABXSqIVdbBxsJbqP8g6SjgpNFFfquf2YS/Mjxd/EUNb7NSjB0Zc9R4jvhU5z275WogA8KzPhGaPqSrPWKt64MP5bLYORDmeXV8qJSPECGA15DdsoHSgfEmnup/Fb7HiN7IrPnN4yHpCb1cUNFvoqPStvvycB+cTrG6PLHY06WH4TlboQZaumPqnwicO4MKzllmehxTvK567bcOr/j1XcNWf2M7k8CTJCfktsngntJHWYo+dXyoEdiK5fmmzNhM7PdT3bB4QpjuWw0CsIVAy5xNk6OQpLskhdIZ//kksO8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tipJljNA; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=tipJljNA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com [IPv6:2607:f8b0:4864:20::102e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtlKh1PjRz2ygn
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 17:17:43 +1100 (AEDT)
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b877050391so257618a91.0
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 22:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797920261; x=1798525061; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
        b=tipJljNAJeDEQmSy8UPt9TuTk0+KCf3w45wJEUBBSfORikPCrhR9czDliTB8ZIe6V2
         3ppdBUbawhQ0CdHeUB+g9/uo14JHYoVLC6I8ab11l7INqilITHaAHjCwCLaCFUXF5er3
         OLr5MzwXHsz98GJVQZQUvL73jZeHdjA1BdTL4sgGeWmQ0d3WzXRCoOZigipebm7LMPNh
         diuZoKdUObM6rZpvVF5bcArQBVGOdsTnxTKOIjENJgEd5+GiQDN3oyNjSkmvgJkJPHL7
         U8M0/vetE4Dy/E5qBKUN35B6weQ7MtswzSnBKZEaAO3GyZ80IkRNMR3cCBUwSl1Y7Gmf
         rR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920261; x=1798525061;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HD6bqBRZ2xwUBOorZMoVfyCPjeU0HfIqFJYtYS09L7U=;
        b=XY7qoY29UFnSqCIz/A7xrlTLoLXK+3FBNcjx1I1z842bFT2vBbeyWmLPPMLgT4Xlol
         +yYTmT5Uw0K8Gxsxr8shnL3K+veIZ3Sd9Jcve+wRkfw1GYYHCIYb1Ff7i83gq9NFRTOh
         HU8WktwjWEkWqNLxrcUgQcM8mCopnrusExiaRMunXK6ZN0A0Biy+zcVN8vWlFWSef80Z
         nMQVlMSWnrEnUkSuAtc3ayE8b0rOZYHvcppXftR2Hv2PK8O5KFzLXSXfcWQoWXPv2k2f
         ZGk2ksdp7IPqOCDxErDLUgELHG9DbBzQoultNrjbNzGdrC4Cz5ipD4oiJWhhFUUQ3S+1
         PcOA==
X-Forwarded-Encrypted: i=1; AL+hErHWVkrNVaFVTf+I7FUwXRIZiKSn53MDISd1vScrqfBz7bG9Xw1MbW9zw0fYSEMMVw4pCCtrrOYo@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFFhqbyMazWusKjUXlhYs8yRt3FTsS9caCEdaLb2D+t3MeuBegX
	zILjLrgWPqGg6q9UUqfelEI+8ubRpTCkFrN528kGCqG5a84IbOm9npivvhAoQe2v2ZY=
X-Gm-Gg: AZFdTZeceHE+Pv+Tlodr93WhGJLproBESZjU99yN78riUvaSmeY10pmRDfXolcusRKT
	f2PneDt81DPUWjRw0dp+pxIU6CL91iPEqVW3ZBAv514E5AOYZiyvYRTuoeJey14phu1xsjKtbeF
	+3YmJrVIKJ8Pd7XttXl2AIqsGIiGhWpiyGK9UWKUgVjebgKVBMw6+T3ZmkBtjuONFQHkNgtbUPz
	/vZUQqujmeiOPuMcnZkd65kocPlP2p/wAFUl14uYwNXHN5QD9evR1nxiqcEg4aIsU6sGvrSnYRP
	I8hrqUBYtUGKyeoTbYb+WbW/2RDyCOi78TNtK0sjXSbaCpsTPJdr9CtL6qjTd5VlLW76NPfhLA+
	FUh7k7v9E5nb8Mvh0NMUR/ZTDpaDLpJrewqmrLMQnCngawzhgNGruG2Wouy2Mo+RdtdKQUaiwaz
	lyU8ZDvBUnXwQl3nOKFXIC4afalpI9ElwZVvwJawE0AsD7piXnII7FeEdCvXEXjqLUx0M4C/ux4
	Vgrq8pHwt+Jtsxdz2TXrbJlMBMPQRyVfovCBjKMS92QQnD+KoC9t5qh9jJmf5AsKXtJjrVhe72e
	hRQ+AzJWoq5XeGWUGUKRFNrysDxqzEHWBk3S87a0ECGKQGfgckXbA99I9tJB4jktz6UPQUdq27u
	hYsYqpDetPb69Sc26U7R4g2iOyIugoKkUp7ItL2U1SDHvHyh3rdTF
X-Received: by 2002:a17:90b:588d:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3bbbb441d0fmr682908a91.14.1797920260970;
        Mon, 21 Dec 2026 22:17:40 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:d8e9:144d:352d:a6b2? ([2600:1700:5ae0:228d:d8e9:144d:352d:a6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm15823357a91.16.2026.12.21.22.17.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:17:40 -0800 (PST)
Message-ID: <34e416c9-06c9-4357-abd3-3aa3aa092aee@wkennington.com>
Date: Mon, 21 Dec 2026 22:17:39 -0800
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
To: Ryan Chen <ryan_chen@aspeedtech.com>,
 ChiaWei Wang <chiawei_wang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Z-Kevin Chen <kevin_chen@aspeedtech.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 Joe Wang <joe_wang@aspeedtech.com>,
 "u-boot@lists.denx.de" <u-boot@lists.denx.de>,
 "openbmc@lists.ozlabs.org" <openbmc@lists.ozlabs.org>
References: <20261221080011.3505787-1-william@wkennington.com>
 <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <PUZPR06MB787491E5C221E568AFA075FD45F258A@PUZPR06MB787491.apcprd06.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/21/26 6:32 PM, Ryan Chen wrote:
>> Subject: Plans to upstream remaining AST2600 fixes from
>> AspeedTech-BMC/u-boot?
>>
>> Hi Chia-Wei, Ryan, Joel, and Andrew,
>>
>> We are looking at migrating our AST2600 BMC platforms off openbmc/u-boot
>> v2019.04 onto upstream U-Boot main. Comparing upstream U-Boot next
>> against AspeedTech-BMC/u-boot (aspeed-master-v2023.10), most AST2600
>> drivers are already upstream, but a few early init and SDRAM deltas are still
>> only in the SDK tree:
>>
>> 1. arch/arm/mach-aspeed/ast2600/lowlevel_init.S:
>>     - Fixing SCU_HWSTRAP1 offset (currently SCU_BASE + 0x510, which is
>>       HWSTRAP2, instead of SCU_BASE + 0x500; affects timer_init and the
>>       eMMC check before FMC50[1]).
>>     - Remaining A1/A3 init synced from v2019.04 in 9ba828fc5e, 0f45281acf,
>>       9d7a2b123c, 88aa595c9f, and f8af74d730 (SCU040[18] PCIeRC/E2M
>> reset
>>       on AC power-on, A3 UART1 routing, debug path disable, vault key
>>       write protection, and USB port B device mode/PHY clock).
>>
>> 2. drivers/ram/aspeed/sdram_ast2600.c:
>>     - DDR4 arbitration/grant/priority register updates in ffdd5528a0
>>       (ddr_max_grant_params, arbitration_ctrl, req_limit_mask,
>>       req_high_pri_ctrl, and regs->config).
>>     - DT-based ECC configuration from e971d16ae7 and fc48a99735.
>>
>> Are there plans to upstream any of these to mainline U-Boot? If not, would you
>> be open to us helping upstream the fixes (either new patches for the
>> SCU_HWSTRAP1 bug or forwarding existing SDK commits with original
>> authorship and Signed-off-by preserved)?
> Hi William,
>
> Thanks for identifying the remaining gaps between the ASPEED SDK and mainline U-Boot.
>
> We welcome your help in upstreaming these AST2600 fixes.
> Please feel free to submit the RFC patches, preserving the original authorship and Signed-off-by where applicable.
Yeah of course, I'm reviewing a set of patches now and I'll make sure to 
cross reference your repo for existing changes.
> We can help review and clarify hardware-specific changes.

Thanks!

>
> Thanks for your contributions.
>
> Best regards,
> Ryan
>> Thanks,
>> William

