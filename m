Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BAA606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 14:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEbw6VQA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp21M4S4Mz30Lw;
	Tue, 15 Dec 2026 01:02:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a2c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797256935;
	cv=pass; b=ec9oPYhWVivulmQoF2rbeZS/RgYtd4NcsVV7KGnJOyqcdP4+Uj2tLhhCn8/QmirmMsTlIh56FO+tCKgHtLPbiWHZfiQ25CkXirCqywxeCajN9fbTI4+aUsqNfGdw2Y/WLex5mluQ1zzub9sn4WOL4zWnnkkhFZytB++jaDjLKaXkkYtKN2eUnYFmtxLsvU8i2T+LLSjWuXnPSffoYbLWZL6DrMEkvZng72IQrobz6bUaw6guvEvwBLDw02R1kTj7AUQe3i0ypA2BJStyg3Ttknya9jfiUeNj+K3es2EwI/p+pJrRLW2DH5vd33EesjOMiiTS+pBOeyEnk56a1bam4Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797256935; c=relaxed/relaxed;
	bh=5NpZKsLIpHJN760juX9cgMs6yCG2Lupd8lIcPy8b3yo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=cMqBre4WjmilDS7cubnQa1fy0Ahp4t7rTgQ5HnRzqpvEHI2X/bWNtbQlmZF/xQ1wYriyLbnTpQwHU9UV/EFCIL4/zybaJz9WdSnRqcrdMsnC675iNrNlk5jeJcKkWfi1yQAZocK88XNM7VIqWq/JC5GeMK0cr/3X+4iBJQ/bvgeBRW0jayL/tNUIAvXQ1lsMyKjqfn7P6eXRFa93zfoQThML/gMgDggX8Ldm8TSh93CSKepk2O+4XPHYsEww6qf87N0BOkrtYy3TOlFwcIbhhbPooBjqJv34YPw+MBkV6ot6KDqcBLvdRuSK5m81zxVQsjRmVqawLrnRWZWSliJdtQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEbw6VQA; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a2c; helo=mail-vk1-xa2c.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DEbw6VQA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a2c; helo=mail-vk1-xa2c.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa2c.google.com (mail-vk1-xa2c.google.com [IPv6:2607:f8b0:4864:20::a2c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp21L02XDz2xLg
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 01:02:13 +1100 (AEDT)
Received: by mail-vk1-xa2c.google.com with SMTP id 71dfb90a1353d-5f03b268ea7so1279906e0c.1
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 06:02:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256926; cv=none;
        d=google.com; s=arc-20260327;
        b=pdB7oH2S/DaEtSQ6mJH/oZEydaoD58h+DoR07Dj8z2wgxKtwItGhm1FyKz1a7HNPni
         B0ec6eHlXUlw3Sbe7yHAwzXMkl54m8sADJ/pQkfVILjidUBbsaSMbS/4T/aMJbuO32+G
         mkvwvSCs3lX625ORxd+LViG91UkpvX7cTHFuV6R+FRUrChnLOe1eCOw54Jw2Qw17XMky
         Z2SBM0QQWOA9khS839kEuDHvDRMMC2h28ilikPqzWaC53msUptNIVfC4YR2yUOIoRJue
         tKb8714+ut8S1+IaP/OcZnXo6wZEj/3S82i5sxOS6wmLwW4+yqvpwaHrjCV5FRnYG8MS
         Apjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5NpZKsLIpHJN760juX9cgMs6yCG2Lupd8lIcPy8b3yo=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=ICkA71JhItYENRwJAgpiKkwqYuBXWO/u+lOEpYtfPX/2X48Do1SSrJYRzESOgXWi6G
         hoSRF0pgPTtCi9i6T509FNn9+GcAmdrek7x3z3EEt1zt+Jm2R78fqxcgGH+InKzW0Y9N
         ID+6xBcvIVwvaE64kfuJS4DjeQ+BjwyDGCR2jG7w4024Xq3GDTtNa0x9imFMZeIVCvLi
         /F8mUQOIPl1IjaJs04OVPIpHSdO8N9SY6mUGrZj3xGAG2ygcVngT9r89WAIZTVH8Y/5D
         8q6lgPLYj4m620z65L+Y4v5Icda5M6b1aORvMg0Y6AnvTF7bibItFdgHkmiFalyOcayc
         JDiw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797256926; x=1797861726; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NpZKsLIpHJN760juX9cgMs6yCG2Lupd8lIcPy8b3yo=;
        b=DEbw6VQASoplJL1g76wnZHo6BsbaoNCrrvQFt3dpVE3fJny3oFSD3j5C+87lqz3hcw
         DdaKSzpAqS/XxwI6iGBhPyD1zspN/+OUXIABBxpTWJPe/REGQlJxhoh9vnMMAdqUSeKA
         pFWF1O6dpEKslx+x05ENir1Up+OzRx90WnI6AIVKsYZODynGs67p+nuBVIwyoMR9ZnAL
         GXdkytZTZfQSM0B+wYgLdC6ZH0GlohZbHYRj2p26+zncVsAAEQhS8p+sUGPM/26QPrnc
         sOqnAGj7zaKnOzaF3Bp+6q/bSf/zK+nwGp6y7BVC1x1tsjoLeC5jqbKYPKAER20m1ZTA
         lUuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256926; x=1797861726;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5NpZKsLIpHJN760juX9cgMs6yCG2Lupd8lIcPy8b3yo=;
        b=GZcrh9vTtNzGklxiV2R9+Lp38q08f/3JqEL36OK/EI+D4xtVNRjy+M/erqgindlOsL
         E2zgdysB+UemL2xvdMq5RA4DAfspotj5D1DnXFqghj1s3Wbx9obt0eOFMkgu0EgDhBAB
         ODy5y68riCLMykZptxHWDiQAc/lwdfZAJgcbzTPvlKJ8l2LENCTgadwT80JnezTJ0e8r
         sjS1pmTrtVIaXO7WkApnIm0BQEWTd8Wih3dZ3OqzWvbLUDoj9E3mBl0sWQuJk8Ccecug
         lAHQ8YhUEA/E9xgZvhG8PfWAGJkY2EQQC7wLNNGTC3sWz4moXYEMJa7OpImmtM29x1X/
         UXCA==
X-Gm-Message-State: AB4q+uEIJwPBzT0iJhiVlkzzBU9zyS03gRBuGOhElV2pwwK2SANBBtKT
	Zcf1HhlyJ1UHWpjF4Gf3FDjt/OCbRVNE4/PH6HHdZStP3NDQcdmjqMybtnbddNz6NnR/dSaeB+1
	XRjxH+tvln9LM4W9P1sdibJrWy1h7nnJCIR/X
X-Gm-Gg: AZFdTZe3uULnRxaLwZFDGtw1InzqWiwzkBFbXNSQ7HbmBO7uECb4I9Cm4NotFQL3RDE
	Y6gxZhce8aMmOgJB6XPiCpfuKlAHfCcfFnkObcsgwQwd7yfhCASb25d/FjjQa2kfs+vive6rW1E
	fJ5OId1YRj2TYt5XS3/Atll4mCX042BETFwTt9egSwqkYwWe6giqeXTr5SjDU74kN4L8dHKF6SB
	aIZIb9iIbxxu0yYkn+1nnxO0j0mRaUJUOq5WQ4TTqMhqnmkveALXpLcJZMY+pV1JXpN+nS22+H7
	8EAaTNIsDJGkypLZxn2MDtzlivGioARB0nw+q+Q0i7YII6BGGm149sIG9vDf7eMCw4QIFZduwMB
	elpDZIoU94fMcxpOaOQzNGIe3YyJqSPKmGIlJomgSacbMkO2lo0OtQOXGbEk+O1OOF2Uexj897m
	IR5dw2eig7KkZUbtPFvUc1KQ==
X-Received: by 2002:a05:6122:e445:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f1800a7d90mr2644634e0c.2.1797256916794; Mon, 14 Dec 2026
 06:01:56 -0800 (PST)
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
From: Andrew Geissler <geissonator@gmail.com>
Date: Mon, 14 Dec 2026 08:01:40 -0600
X-Gm-Features: Aa3M54rdc3dn7EXssa_daZm-FQeOqmad9j2igT9UYBACRpr8OhXRWr1gL87If28
Message-ID: <CALLMt=ph6emvaBxMaQag74CXuah4ZkqCA28hdxSLv+2jBk9tJQ@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: multipart/alternative; boundary="00000000000018faa50662987c04"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000018faa50662987c04
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi,

I nominate myself.

Thanks,
Andrew

On Sun, Dec 13, 2026 at 7:00=E2=80=AFPM Andrew Jeffery <andrew@codeconstruc=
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

--00000000000018faa50662987c04
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">
<span class=3D"gmail-im">Hi,<br>
<br>
I nominate myself.<br>
<br></span><div><span class=3D"gmail-im">
Thanks,</span></div><div><span class=3D"gmail-im">Andrew</span></div></div>=
<br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Sun, Dec 13, 2026 at 7:00=E2=80=AFPM Andrew Jeffery &lt;=
<a href=3D"mailto:andrew@codeconstruct.com.au">andrew@codeconstruct.com.au<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">H=
ello,<br>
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
</blockquote></div>

--00000000000018faa50662987c04--

