Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1E9606A32D
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 07:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nLj5wQSY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnFhZ4kRpz30DZ;
	Sun, 13 Dec 2026 18:45:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797147902;
	cv=none; b=PD3Fk/seZbMedWEdMXnwXUkP+FHoOUMQqsIZpL3st773jDtnrGbM7gAKQ6YVkFQVz1dxVOn7Z1LfqVRSZ/RlGDYKn22fLyWwzit51iuHvV/vv/bmrWjmnOsu7xujJ3A9njETlIFohsfKqKU/reDTKjAkG4hatXRsb+sUZzNMyzKBZ/XeReF1txBTlnoAsJx4d0O+JuFzznJmaoyd8vXZm5nKm2fFvLYR8ucJOZP0WbJ6Cu/sGYm8miS9iFFcinkyRibrclP5+GWhuiLEFqs7sdZ/9w7DJeDQVhgt3yawU9FHh0Iof74w4mlvHF3X/Bpkk97USNglcTmn/UmjPJ/KSg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797147902; c=relaxed/relaxed;
	bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=gB8OrRGJRm1XE+RQdhIbhp1ySDdjaxHeUkZ877gjD9yqgnytDT3x4oRQ1JrThNDURPyCcC1THqz+Q/a3QBR0cqBMu6O9NYGBmQWdaLS0UgI8pwplEMfp0cKG1D9RH9mDyhSMEVXgPWraaxW8Eg9AhEntgdizaztLF049KYDiSpzDIibIfE+Tgypfz8BsAuEnykqKvxIIAINw99f2LglcgsUKzjp/RdnfF/1Rd7c5jISSiq7ULjKVZL0ZLPPSGtWZ6/m9RDkVsI77iu+880MSCd/Tr3uS3DkY1S5EW23cSgylipmWFqRyxMYOEhbylSm9gwwcKlsiaiNioPcCCDqT0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nLj5wQSY; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=nLj5wQSY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com [IPv6:2607:f8b0:4864:20::132c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnFhX454pz2ykn
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 18:44:59 +1100 (AEDT)
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3874cf36e63so3491584eec.0
        for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 23:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797147897; x=1797752697; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=nLj5wQSYaW0x8cHOU70r/fVomZ+Tln4IA/lWYiDrYtU817xwYXT5t8SLc+mK4BXYf3
         t3mnZnFVeiMe4skhdrE4+C3FtuiHLXnPGFEbXWvxGn7WV5oTbaaY6+b3BOcmi3kzu10m
         Fz97Q8dBddj3z7/mo20BvrCgyt7Ra0XfhqaUkS9TckXz6btLqiRMv2gfqemJEdN+KmKR
         hQbIJif2+Z9RokQSoIapRacYpF4swKw/5c8d+sfGKE3mThw5T92wE4eRld1tF0OPJWlS
         hNOX7tcF22TH2XFBkmKGl/g2fyxjKMbMJZrbzXfEeVLEkn8deG9nZT5ylF/0SWNkxDd9
         uJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147897; x=1797752697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=YZUmy2UbkuC0hRkiagO97lNKiecWnL9A6XpORCD2lyxOGVUri0vHfeBwuRSOeWktRU
         Yj3GIKtLN5AKdr/urUc8vapGeJq7tH1hsuWWIlIJPD8G3vPGIUfFLPxGPZYAwMFAsDWB
         9qvCds4NX9/3LWBe5Owa9qXG0FXO9GluRVpWi4h9ZbDv7QKUtG4jNM/qfMBZJniXmRE6
         ocXOq+kMC5gjjnwifw40mCgEAII4X9qOtMF9mpGUZ+xG1mvPn6M1b3HvlA03cYaiz1LU
         ZVxwn3ZZ5QTtI191/FCgLhEPxZT6vrebAKt5nO3ZbwBTqRJmjEXcKo8C33UHdxumCupQ
         wNaQ==
X-Forwarded-Encrypted: i=1; AL+hErEhWQn2LTOjtMxT7pIA0risX/6d+2lbfSn8lBtRxctxJW7yWtSr4BPyHSZ5hGMLAQZj4nZFpI6/@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEe3+HI97qHKt5/d4sCdmfLEAhzAp/92JwndADH8ZUkIxZ5H3ew
	EV8qjQeSsUeFDmUTywDdxm0ilek2DKJb+Gt0trCw6N2ctyRsqGVmtZAmiRms0v/ir1A=
X-Gm-Gg: AZFdTZe7Epfs54J8wMhuu+VquSfpG6gnuY5Lwk+tz1kpW3fHxI2Y80KKO3+ZdUsJXoR
	UrcGeb/Sn7DV1BU20z1zJVzixqkwJ/IBsgHfQZpCE1wJHoErU6o6pl9dIUazgtGN0BpfUhBjPCP
	/tvduf80mf38yqdWRgNFmEtjM6LGo+iB3AJk1mhczt5wWWd6LUGiBk8sVudI3MnynW4hCCDF/S5
	u2fDvsuUR+knxJ+van3KbJrJJ9bGjSiY1thFBbR9A5YrGPTnxHf1tTFn2ly60cLI8WOWsw1qpb4
	aZcL/18jbXJ4usv93S1Jrg2sms4Z9q35QFJYp+OUTl/YotRMi+1aobRt04NhmMlw5L8REEODNpL
	xGnxm3Tf4GHJOg+0/5eHretHl/rCw27UNm9yMsDemvm8YLGOdgAncX4i8oQ26TTGxBOdtwVNTc7
	qRwnWaCITtN1qyjZsUiU1zuSfdM7/FQ23Fjt/WEhNs9RvzF+Xf263JpmKJvf0U+uOO/mQOCrA+z
	LYbag8OrUDhjj1GqnUVq+Pt/petFLnt0wlseWzlbVIZRgO+UNNx1p6VKDdvde2DTh5gz5L0uI4/
	FOAofUYtVgHU0aRP4hFj+40Z0cfdkhu/wMuCwuWrTxhOJ4GXbJsT1a7UmL0kiIhs1DEcm1b+D3e
	5E1TKJzM=
X-Received: by 2002:a05:7301:1f15:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389fc97a737mr3413435eec.34.1797147897252;
        Sat, 12 Dec 2026 23:44:57 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm23268682eec.15.2026.12.12.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 23:44:56 -0800 (PST)
Message-ID: <007498b3-9da2-4b2f-86b1-ba164f15651b@wkennington.com>
Date: Sat, 12 Dec 2026 23:44:55 -0800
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
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: Jerome Brunet <jbrunet@baylibre.com>, Tomer Maimon <tmaimon77@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>,
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org,
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
 <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 07:42, Jerome Brunet wrote:

> On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
>> Hi Jerome and William.
>>
>>
>> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
>> <william@wkennington.com> wrote:
>>
>>> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
>>>
>>> My bad, we have been carrying this a while and when I first glanced at it
>>> I thought it would be a good idea to just send as-is. You are right, I
>>> don't see a good reason to keep it.
>>>
>>> Unless Tomer knows of a hardware constraint I missed, let's drop this
>>> patch. Thanks for the review.
>>>
>>> William
>> This is a platform design decision, not a hardware limitation.
>> On NPCM7xx, BootBlock is intended to own clock configuration,
>> including the SPI clocks that feed the FIU.
>> BootBlock selects rates that meet the board and flash requirements,
>> and Linux reads and uses those rates without reprogramming the
>> dividers.
> Are you sure it applies to *ALL* the clocks in this series ?
>
> I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
> that tend to change rate at runtime. That is not ever needed on your platform ?
Agree, it's actually annoying on our current systems that the upstream 
drivers do not respect the clock divisors and silently discard the 
frequency settings that we set in the device tree. Technically we are 
able to set them in u-boot or the bootblock, but it's surprising for new 
developers that linux does not set them.

