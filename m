Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA17C606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 21:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tanous.net header.i=@tanous.net header.a=rsa-sha256 header.s=google header.b=UGnj1+om
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpCt35VQRz2yCP;
	Tue, 15 Dec 2026 08:26:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::1035" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797283595;
	cv=pass; b=QvQVqic5EJp+WZ8035nM18epXqJlppzovHwK53G0z97IgQSOl1z2ral9pEroRnMGBPgn+bWikwoi4+ZX3yQzgJn6tKXLrYLLDF9ShXZUyST9sISWlqBP4yPzyQyDSIuGAjzFvROcEmyGpksJINQNlSuODP+cSN7ttRQNs64aycoxaHOcQZJzxjB8cJIt5p5sEmkTywpaRfMVlgdIPZ3rc/tZEKrrkGfuD18/A9ogVvUFzLiloIACR2yavDsIKOY6dvBKcNmXqhU/tddSiko9QD4Yz5/6qpiI3vQ8/j4cgqAcZsFqAf+MUfoR4J/tdIXKXRzlIkafH7REmjpeIjtqEg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797283595; c=relaxed/relaxed;
	bh=8YpHBf3W4ZAkQ241/Z1jFda/3ndG8HRlmFZKWoRbl2M=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=O8jWASBpqyENVEA7X+5oPmRVl7hg8c6kyKWpQUjEp29mQS9uxrDV9nJsIc1ZLsL8o/YoMKtTkE+kLMAi5GnNCrj1memUhwwPbD3e1QaWI7H9yqyzM2BuZVNXSeeFo/g/LktRhgMa0XLiW8wYimc/7UgalZZUN6kbF+4DhgIA0OCI2uhRiUASfaEJX/I0xLUZBqUUVk8w88Dm6/XvAbLsfzPUf0pEmErW39oam3OJSVma0orwUHgZo/TSFw7V0vUwEbCihb6Eg6pE799WPPFUK9noNXwyiZCY3rh6KGA33E9kAkAc2SMRfAN/gjDiI2MBmfHvssGDFGO2RnIDiZJuPg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=tanous.net; dkim=pass (2048-bit key; unprotected) header.d=tanous.net header.i=@tanous.net header.a=rsa-sha256 header.s=google header.b=UGnj1+om; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=ed@tanous.net; receiver=lists.ozlabs.org) smtp.mailfrom=tanous.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=tanous.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=tanous.net header.i=@tanous.net header.a=rsa-sha256 header.s=google header.b=UGnj1+om;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=tanous.net (client-ip=2607:f8b0:4864:20::1035; helo=mail-pj1-x1035.google.com; envelope-from=ed@tanous.net; receiver=lists.ozlabs.org)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com [IPv6:2607:f8b0:4864:20::1035])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpCsy6Hq5z2xwL
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 08:26:29 +1100 (AEDT)
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so6543a91.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 13:26:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283587; cv=none;
        d=google.com; s=arc-20260327;
        b=byUPRboSE46z8MLh2wSV35b5+Ved9dK7SgXFeWsqAoEz4tnHfBL4zFegoNFauQUiIj
         9G8L4SWtMeAosnSfxGGh/ZzZmIJ/dRu5NSEpom1KOZ8R0B7RIlimlnXocJN2w27vN4zv
         qNoGAwKNC1s8w3hbkU5yqzHbRxMWYqDRl+wca2Vs5QiEg1jnU29b9JwyhM85ZRQLjbWc
         cQANhWyAgaD/BZhbLlnzCFPJqa2kB5U66E/6q5w2eypGdq7VbzFHwJggOpcDIUMvEF94
         6JgozSljse314FarI1iv3Xmqh5rI1HIPpsf7PZhtT4IOLMAFXcz/zNwkQzdkVOR/BVav
         mZmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8YpHBf3W4ZAkQ241/Z1jFda/3ndG8HRlmFZKWoRbl2M=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=lC9zcBWdTio5jb2JeJ+I6xIswXouvckeRztsLXjbUutHGI9BFwzhpARYS/4pbxhMY8
         fh58q1owywz4vhm0IXmLJY0Peb3n1cpmIyx0fqMk95IhlD0av/xAlsmGKwQPb55Gcea8
         BEK2mgzEaTY19WJ3jfcH79hCmEs01I65682U9xrdUH9uUTDpr8IDCcfH30z1cRf+kHxv
         5uuMb+Vt3R6XRB2zwVBaxaEt5pTzD6CqrdXNA6PJSQQzAeSz4sQWLD2N565MIn9IlX18
         CDT47yAVjBA62LU3tRIo2tlVGHJ/ExVH9k/7m/C1rR9/hcnAmJxUwlYMexullTuSKmuE
         82/w==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tanous.net; s=google; t=1797283587; x=1797888387; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8YpHBf3W4ZAkQ241/Z1jFda/3ndG8HRlmFZKWoRbl2M=;
        b=UGnj1+omsAhvP/7nnU43ERvZdZ5s3ThDPnmvZZTTF95Wx4HaLq2CoN+GlZC1W9pzCs
         hvuIQ23fVcxcobUTABaGnT0Cj/O9dMc3zBhgPextgoWfae8KTIyZpFB3r+H1ZUBe35zq
         cLUgAwuz5dgqHGhO5ZaMdYP8pXb5KB8INZ78OhPCrmF6MDcMmrtUrMJYIlurow5AEp39
         xjboURJ/bDuxpfVNMcEFCRQu3zuzaZi4l53HiH9Sm6CpDIfmLetVOXXXG/oqHJ6tGtHz
         8G2hnOQcJx1PCZo3UEPoTvFWYeXn5rhKsGdloagKdKntecQtIevSO3/mD8jBcdJJ/FmA
         OPgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283587; x=1797888387;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8YpHBf3W4ZAkQ241/Z1jFda/3ndG8HRlmFZKWoRbl2M=;
        b=cVJ34RaFOabf4CG2u7xdFednIdgutWjyti+JppPLaqPYJT3DD2/zGjx3R0rHJ0rXP7
         pAaNluYC+yFf28gbhoOAjlQVzIEYVXCwOaI8ina30dFLcpCSnlo8BJi+PE9daa+BHLME
         ZPSowg9wZUMh00dvxg+CGlJ0ar+mFr9bS0cQNpOsUj1ECzxoSXYMvEjWgwrWUc/nU4pi
         4+IcSxxn9rB0RpThNwezhAZMk+WDJzdyAutKxPxWxh9Qnr92by7MfUxWxKy43cXJAwJw
         1gasTUq5GR0jSihXYHEYBX3aclF7YKtwWChNb22cA1n1lUhp06s/LqLkC84sbpu6ul0v
         4X8g==
X-Gm-Message-State: AB4q+uFmjgiXfnr7+WA7EaBLzVMT/vGBbXRI3lxQZO1M/aYYrGkjiX6l
	V5dDW4redQ7A47FofkEayOvU1ZWFV2HIrS6y05kM/Qjh5QWbDFFx6NS40s5nn9qLbsKNNgzI3cW
	wMcvoueS8wHRSmqQRQn24BPPtK0SZ2R4dIbJWfcoSxzW1cY152Gzi
X-Gm-Gg: AZFdTZcuqgq5yOkCI5uOjNDv5sE3+oUFCfM+G8h1vgJDYLsg753mFJNWejEaCdtpJ1w
	YNxif0LX91PzDu4QLZpI6VCiwzTSb8RTVJfIeAdqrO9MdZB5QNUwgjLBLEfy74TwV9QYtbfMWB9
	6LXdV66kVgIDvjSXulcipoEGK+Bl/ZZD9Squ1ZKChFvls7uvBJahAP3+Zi9zpChiHKTSUVbdYOF
	gpgkPOOJLdQUc1OzsPiCH++JiZYIYDG73ZE+geThXQ4I2ANPGH5vYJe7jGMLwhtL/AatpMoj2T/
	/iTpLnR2EuybvdgcIiZqRGin29+t/e/MzcFrDTzytBQS1mLSi8feRoj0KAB69s9F4UAaAKKbenb
	XCr71LyFb3iId1ViQlVWKzIGaIVugA9ZnptrdXoyigEg7khCVehZd8EpQSMkc0tZeGJu3
X-Received: by 2002:a17:90b:5610:b0:3b5:a3:442a with SMTP id
 98e67ed59e1d1-3b8ea018905mr6363534a91.40.1797283587013; Mon, 14 Dec 2026
 13:26:27 -0800 (PST)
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
References: <9716bfd6c819b2fbd2efc48c912361ec363f6f5b.camel@codeconstruct.com.au>
In-Reply-To: <9716bfd6c819b2fbd2efc48c912361ec363f6f5b.camel@codeconstruct.com.au>
From: Ed Tanous <ed@tanous.net>
Date: Mon, 14 Dec 2026 13:26:15 -0800
X-Gm-Features: Aa3M54odCEKhfZ7yBc9QtY1w_bpU-XLRbS6oRQ4sZ__6hMAZ1BwwyWFsF_szXck
Message-ID: <CACWQX80wg9GhOjcwHg6dRBCMJm9PtV0c9tk+TeeQ_hbkqcCGsA@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: multipart/alternative; boundary="000000000000c3d21706629eb131"
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c3d21706629eb131
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I will nominate myself for re-election.

-Ed

On Sun, Dec 13, 2026 at 5:01=E2=80=AFPM Andrew Jeffery <andrew@codeconstruc=
t.com.au>
wrote:

> Hello,
>
> I'm announcing the beginning of proceedings for a delayed TOF election
> for 2026H2. Deliberations on the lapsed election can be found in the
> following TOF issue:
>
> https://github.com/openbmc/technical-oversight-forum/issues/69
>
> Members elected under this arrangement will sit for a shortened term to
> minimise future deviation from documented election processes.
>
> The roll-call for 2026H2 is available at:
>
> https://github.com/openbmc/tof-election/tree/main/2026H2/rollcall.json
>
> Three seats are up for election. Currently those are held by:
>
> - Andrew Geissler
> - Ed Tanous
> - Manojkiran Eda
>
> All 3 are eligible for re-nomination / re-election.
>
> Nominations for those 3 seats may be sent to the mailing list by
> replying to this email. Only those eligible to vote may nominate or be
> nominated.
>
> Nominations are due by Thursday Dec 31, 2026. The election, if
> required, will be held for an extended voting period from Friday Jan 1
> 2027 through to Friday Jan 29 2027 inclusive. Details will follow as
> required.
>
> As usual, disagreements with the rollcall results can be raised to the
> TOF.
>
> Andrew
>
>

--000000000000c3d21706629eb131
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I will nominate myself for re-election.</div><div><br cle=
ar=3D"all"><div><div dir=3D"ltr" class=3D"gmail_signature" data-smartmail=
=3D"gmail_signature"><div dir=3D"ltr">-Ed</div></div></div></div><div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">On Sun, Dec 13, 2026 at 5:01=E2=80=AFPM Andrew Jeffery &lt;<a hr=
ef=3D"mailto:andrew@codeconstruct.com.au">andrew@codeconstruct.com.au</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0p=
x 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hello,=
<br>
<br>
I&#39;m announcing the beginning of proceedings for a delayed TOF election<=
br>
for 2026H2. Deliberations on the lapsed election can be found in the<br>
following TOF issue:<br>
<br>
<a href=3D"https://github.com/openbmc/technical-oversight-forum/issues/69" =
rel=3D"noreferrer" target=3D"_blank">https://github.com/openbmc/technical-o=
versight-forum/issues/69</a><br>
<br>
Members elected under this arrangement will sit for a shortened term to<br>
minimise future deviation from documented election processes.<br>
<br>
The roll-call for 2026H2 is available at:<br>
<br>
<a href=3D"https://github.com/openbmc/tof-election/tree/main/2026H2/rollcal=
l.json" rel=3D"noreferrer" target=3D"_blank">https://github.com/openbmc/tof=
-election/tree/main/2026H2/rollcall.json</a><br>
<br>
Three seats are up for election. Currently those are held by:<br>
<br>
- Andrew Geissler<br>
- Ed Tanous<br>
-=C2=A0Manojkiran Eda<br>
<br>
All 3 are eligible for re-nomination / re-election.<br>
<br>
Nominations for those 3 seats may be sent to the mailing list by<br>
replying to this email. Only those eligible to vote may nominate or be<br>
nominated.<br>
<br>
Nominations are due by Thursday Dec 31, 2026. The election, if<br>
required, will be held for an extended voting period from Friday Jan 1<br>
2027 through to Friday Jan 29 2027 inclusive. Details will follow as<br>
required.<br>
<br>
As usual, disagreements with the rollcall results can be raised to the<br>
TOF.<br>
<br>
Andrew<br>
<br>
</blockquote></div></div>

--000000000000c3d21706629eb131--

