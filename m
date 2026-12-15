Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810C0606A31D
	for <openbmc@archiver.kernel.org>; Tue, 15 Dec 2026 10:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAukBIH9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpY4n0nWKz3c7n;
	Tue, 15 Dec 2026 21:22:01 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::631" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797330120;
	cv=pass; b=epTZxBydsapJa7ifAVE0z0sHejIjBnUlCrZxALgTV/5rrRHIK1+ZXJELXMo1cr4f5Wnu0bylCaTZTCOqXY5yJqn5P3AFlOWE14DQ2u14lvkP01UDN+HIYMuVimwKn6KFKfMQO8T62N2pxlUyn5uFCvVPJam8mGsVgRnmUhr/Twt6f7g6VVomq+H+B1ykJuJ/SGfGII4Mivdbhf1OG8PmuaGUrvnHJd6gb7aZDzpFSgKlwmz7YueBzwr4MAEHnEiojuXpi7QDS8TzELhSgsQz/Lt464DD5k1b9F8T5RLF19K8mY4gHI/SbqEBkGpe8s+pj73+/th3Ff//xXh9CORQzg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797330120; c=relaxed/relaxed;
	bh=JlbnH0jQZwSO1IUML0LmaoNCc48ykYLO7vDwOBjn86w=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ahprhyZ2OQ2iaOuVboq+lfQ43vcS64gKg5vkOkqPEiFkj8g9DC8KCVOmGgIAF1MnTo8KJjU+jMGCMBmXZvaHUlrgkLasMJdsbFy3XxdaE8R+UMdYBRUzYBaf8FDS3b69MEvDntIQJKITiKMjCPHJJm4wk8gsnyHZklinBodqVpQNIlDkvTKjWC7y+lMr9iDJRkH9kudXYFpoJasounUn1v9pGi+CyVdvBjz9fDOve/Z3Cykk7UD/wxaGY/G2fpeHTy2OzKJSYI/WodO8NzN6iqEk7q1pejhbmlyH42qeu2XUI0vWGWB0zNBbTJK09Lp4olGRWNwWtK0lj8AtwhFzSg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAukBIH9; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=ojayanth@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAukBIH9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com; envelope-from=ojayanth@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com [IPv6:2a00:1450:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpY4k2c8lz3c01
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 21:21:57 +1100 (AEDT)
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5235be7be9so93730466b.2
        for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 02:21:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330114; cv=none;
        d=google.com; s=arc-20260327;
        b=a00usJAq0zx+3ujvWNaP8au4c3sZMiNMOtKjXCkh62UIv6bjN1ojbMH5W8wFcX/FTT
         5TLqpLhjcBTbKiCgwHavm5s9FQINo4PK7DN8dEidfv8oYIVju95/Slbe1tD4cI/23AkN
         LiTr9PPCoZP7L9dXwjmbIUWW3+q+gjuDBhp8iMONvGAJsWCf7Hta2AGNzDfKuAeaPdXP
         Iv4GpTnpjeF77IQC1p1wzvAWO2I2kgxAjLG9E2mmaBOVVj558urpkE/t2BDox5cG37ob
         vxZxd7l4g0xnGs3PaEUYY90WIEUBECR8+sQ6S+LffKZbibhlk4v+j31+8l7l+pZ1mYqA
         HmyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JlbnH0jQZwSO1IUML0LmaoNCc48ykYLO7vDwOBjn86w=;
        fh=bEZRiGFExmF2ONsj7/Rq/5BjdTDtZvbGBMUoTIi2MJg=;
        b=AUqhrGWBPjpkAfVvXzasBOuglGcWl249vOr9dBj2UCSUxhUHhGaXnwlwr7nRTZTRPo
         G6/CiypdJmvkSX4LQI1JXYoZYHe0MwH2dQJeWhzoeJwyTG0UOqTqEpoDKVFPdWga2lBH
         EgIxVh2zyHOD1+eLhcfVr9Q7uBs/+AkWxc88Ec+yUYAe5FYOfIAlxFAynk6snqw5P0Vr
         1Kb6/j4LchjRhP5KikvkoU6FFdpWKCkr/w3nrERPUM1hawRG1wnWhGuFDay3t/DuRRup
         joPHviQMIesz8xqGRjyeiCOPy7q/YGNWt4TyREJ/EXSKTaa2BqcW2Vrm6D31biDX4NeV
         zFQw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330114; x=1797934914; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JlbnH0jQZwSO1IUML0LmaoNCc48ykYLO7vDwOBjn86w=;
        b=EAukBIH9MP7jLKFiQwdxjrwbMFvIdDjNUmgOMY4T5nn3NURVMc0poSdgdgqvTaXQT2
         HfApijRzKPOrmFkPWPJS2GajUiq7cfKRImQ8wW5NH9G9ZmEtNp40ErEnLHmNpu7oyvQF
         miPoIeI5+IkHq02fGIcoyjkd1IdfPlMj4dx6E35has+00MVDeIgxuAN62T5T+LKF/K1y
         97z9y+qVIzAu3uDEuZ8cujkUKD+NAvl0LaK9l2GWc0MWrwHQfLpm2wZKmkDaK4cdY7/u
         B1hd/rD1U9yLcmp+P1S63lsHmY+MxS3FAo32pWu9N8YOlxVWTSqLCFBBhr9uSyd1HPe5
         4DOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330114; x=1797934914;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JlbnH0jQZwSO1IUML0LmaoNCc48ykYLO7vDwOBjn86w=;
        b=aXj8s6M+VAGMeqhIr+Zn9V0Y9FI+Eh56PFf9i+L5lNIyAqvWJ2EH8k9rXTkFgWwbwC
         vtjMc8oHy/5jRwFbZQBPp6R+0FFc2cmZky8FYG1SStWV+cNFsF+45Wk396ABGwf5JzGl
         R69gdfSAvGr28lDjT5u3+nz+dJAVUmwZp71kJRB9IltKESG/8w0ZvWFtwWtM1CDLG8ai
         WjriJ/6eaEEAMYlkbPuUHx031ZE6inwJPtdBIY3dXcJ/wpYQvdCMEwn63PzaOwsudOko
         UNB1417Un0G3tXuKaTQzVSLVoB7iUWUPMUpfZl4s5WXc7N4uYHmOjC7PcQBVIzySxcmD
         CpwA==
X-Forwarded-Encrypted: i=1; AL+hErH2S6H2GbO7UtEYNWsM9PTAuHR1kX2G4Udy0OcSyJrB5YslK+2OjR+K4K7XTGnKCYL/hexmB18h@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFUab2p4BIkePSoWsDbBM1vTbLhng8cpVjiwqkifl6k3XStcr6B
	tzNXoQeNsAxu5C2PSnvsfaoGXscC5bLvd8PXQXEeeQOOEWSaf7xsyeeNXQ4ewDI4UrYKHE8IYUa
	6J8hO+6D76LioqiLopWnwgeZTYwA+uos=
X-Gm-Gg: AZFdTZfKS0TwtgQFKqF02vA5b1/8d87/Fxfa+fszOBse8jy4clVgNH9C4Xr8y/AV9Te
	Hf18GSAPShftnfCKkn84P5Usnhq13D+m1PXlYh8INvzNJ6b6DoQjVc4etEGJE7ebamg5aS2gWSF
	4N9014dQtbATwf6AchgXEc/uwOq37PokXgM6TDG4r5yxq/o7fNolXKqq722UA+6HYJm8Ea8wS5o
	/NxS9m4uxhbIAbF7cBlipF6FGW61MRzhKyZZGFFz89t05bdmZapaD1jhzL8VGOm1nWHove7sxj3
	NYKjMLkUHix51UajNdCFLwlGfy1p8tKQ9WmG3urkRkpjFbJTN0bvYpHUjolOP5b63DJz4NcPLbr
	iFNvskMDgxPPyTSKQYZuqECKUo83tUR8LYN6Es/85QU+q+UYQH3IPH0Nvu9cfqDqb7PyPP0bK6B
	bo3dQmCg==
X-Received: by 2002:a17:906:9f8a:b0:c55:4945:37e4 with SMTP id
 a640c23a62f3a-c564b83baf1mr148530966b.32.1797330113302; Tue, 15 Dec 2026
 02:21:53 -0800 (PST)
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
 <CACWQX80wg9GhOjcwHg6dRBCMJm9PtV0c9tk+TeeQ_hbkqcCGsA@mail.gmail.com>
In-Reply-To: <CACWQX80wg9GhOjcwHg6dRBCMJm9PtV0c9tk+TeeQ_hbkqcCGsA@mail.gmail.com>
From: Jayanth Othayoth <ojayanth@gmail.com>
Date: Tue, 15 Dec 2026 15:51:41 +0530
X-Gm-Features: Aa3M54psk2WfpioVib3XnoITC99t43BgUsF_YBpYEfU0ZEKdMJTZP4eA29aUt-w
Message-ID: <CACkAXSopcEu6nciqtdRRi3mhxDfvVOK=cNVdVg0=gVkRti8fLw@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Ed Tanous <ed@tanous.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>, openbmc <openbmc@lists.ozlabs.org>
Content-Type: multipart/alternative; boundary="000000000000f2a3150662a98654"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000f2a3150662a98654
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I nominate myself

Jayanth.

On Tue, Dec 15, 2026 at 2:56=E2=80=AFAM Ed Tanous <ed@tanous.net> wrote:

> I will nominate myself for re-election.
>
> -Ed
>
> On Sun, Dec 13, 2026 at 5:01=E2=80=AFPM Andrew Jeffery <
> andrew@codeconstruct.com.au> wrote:
>
>> Hello,
>>
>> I'm announcing the beginning of proceedings for a delayed TOF election
>> for 2026H2. Deliberations on the lapsed election can be found in the
>> following TOF issue:
>>
>> https://github.com/openbmc/technical-oversight-forum/issues/69
>>
>> Members elected under this arrangement will sit for a shortened term to
>> minimise future deviation from documented election processes.
>>
>> The roll-call for 2026H2 is available at:
>>
>> https://github.com/openbmc/tof-election/tree/main/2026H2/rollcall.json
>>
>> Three seats are up for election. Currently those are held by:
>>
>> - Andrew Geissler
>> - Ed Tanous
>> - Manojkiran Eda
>>
>> All 3 are eligible for re-nomination / re-election.
>>
>> Nominations for those 3 seats may be sent to the mailing list by
>> replying to this email. Only those eligible to vote may nominate or be
>> nominated.
>>
>> Nominations are due by Thursday Dec 31, 2026. The election, if
>> required, will be held for an extended voting period from Friday Jan 1
>> 2027 through to Friday Jan 29 2027 inclusive. Details will follow as
>> required.
>>
>> As usual, disagreements with the rollcall results can be raised to the
>> TOF.
>>
>> Andrew
>>
>>

--000000000000f2a3150662a98654
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I nominate myself<div><br></div><div>Jayanth.</div></div><=
br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Tue, Dec 15, 2026 at 2:56=E2=80=AFAM Ed Tanous &lt;<a hr=
ef=3D"mailto:ed@tanous.net">ed@tanous.net</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto">I will nominate =
myself for re-election.</div><div><br clear=3D"all"><div><div dir=3D"ltr" c=
lass=3D"gmail_signature"><div dir=3D"ltr">-Ed</div></div></div></div><div><=
br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun,=
 Dec 13, 2026 at 5:01=E2=80=AFPM Andrew Jeffery &lt;<a href=3D"mailto:andre=
w@codeconstruct.com.au" target=3D"_blank">andrew@codeconstruct.com.au</a>&g=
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
</blockquote></div>

--000000000000f2a3150662a98654--

