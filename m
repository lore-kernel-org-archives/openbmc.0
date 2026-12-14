Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C73B606A329
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 13:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5juIrJU
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp1Fz6q0vz2y06;
	Tue, 15 Dec 2026 00:28:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::536" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797254887;
	cv=pass; b=FriRzckdSh6Lm2o+ZHrHGlg46CuJXpbpoiUPTiTu+KG6FoAztDUPlsi9zr3w1IZtZjuXva04O2QBS6Zv9qIJmyBD5iWFrwdypl1TZ8ssBtl4qGSiblL2dee3zDV7fm68B45KtPyTfhwFPMpSAjo5n2Lq/2kjzfKCogaypQys/64U+kDV4ObPGHO5izteEd+RbiJ0wd9AxpxQtcVM+nMR/C54pCQ//J/BBtmbqMkBxFFe/gARNVmwyoffVtyKmVwr1psceW46qTJ+BX7jb34ovk+yByhlhlL0JQ/YTecsn2JEtOb4oZaS/RFK3gAGZE1b2qEES3ozBSe5lh96g+IFsA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797254887; c=relaxed/relaxed;
	bh=NEPfaXlEQWqNFlk8wgmzeZtGNRSqD6qh1X47B34pswk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=Msaxi4HBUkvejkx74AChfecb6U7u5hq6VJiqBdEmFJd6B7ndohsbChdW4GW6BpdJvgMrbl3p0AxzjQkiQiewFZ0XYH8iErBEVqx7xLJu0s53qNUhbdlRXIm2dV0hcqy97/90KXJDO58FiHLmigssjxFLpjvpovzc04eCRfD1X0u7lIfRreJyHAEzj+A3kXNsRByctt01kPFfRWzALNszGZbtRL3GT6V+1qslUOKyzc8NXLr6prysvBQ9oSlQVUSi+/TYyYqxw64Z4Mz7/+cKAfYzA2CUwYiZqECef3MSh1VMLDWeh/2Uj3mvQkzamY81Kee6QLwAktf5AFayliJYKA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5juIrJU; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com; envelope-from=deepak.kodihalli.83@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p5juIrJU;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::536; helo=mail-ed1-x536.google.com; envelope-from=deepak.kodihalli.83@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com [IPv6:2a00:1450:4864:20::536])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp1Fx6dV6z2xyj
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 00:28:05 +1100 (AEDT)
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so9075a12.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 05:28:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797254881; cv=none;
        d=google.com; s=arc-20260327;
        b=FEYIQWYSZsz/adgUsV54CfgEXPnAK1vv+Pti73kvitrIAmsd5gM+EvOYCM639L8xcl
         WlhuwpF27yIsSyt/6aXFmUfOsAUF002HfII/gKZPmQn7f3pxfeMMOvCaBV2Paackb4Mq
         mdSMXcNqO3wi1ueHAKrQeutvV7WbCuwNT4ueVqHNfE+l6XdWz4DkAT5T6vAyY5fqU04N
         7B36e1GIulXegCC+McfBVTw3mb3rDxZcadx5Y3mV8rVB6wghLJN50YL2Al3tajwVDko4
         b3FI5UplJ5czEYRZv8SGw8UsBfNC2IkSxtRJ/Zft4BnVS6ikmnwIgQOv3JE2xlojtKy4
         6jTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NEPfaXlEQWqNFlk8wgmzeZtGNRSqD6qh1X47B34pswk=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=kvsBEhsHNSCiNsdWR4IZyKH8DMKHpawnzmFoia6KCx421/MzMhcEsOBYu9jFxAU0p2
         1YfMeO6JpUQzihZHH17nD9AXdoJ9dRVqB2MID8IawYVhpo6ROAObBjqnBsh6fRn7tQUG
         +BRSO4LotzgcozmpINvyIN6QI9r2GNv3yTzUmXzbBQq+bnPMyZxWnIDOlnElMy6TGtol
         eiItocqOlrJGH4bveEuES6Uf8bgHAhfYULtpffEYnEVnYJyi3UrYcgqDRwKM5FihCMRp
         PH6j3FHV7pXJ8e5SlwZZq//Ypy9kffVhkHdA0rasHQ2II4ZBJfIEAaSHX9ytw3sBZcQS
         41dw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797254881; x=1797859681; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NEPfaXlEQWqNFlk8wgmzeZtGNRSqD6qh1X47B34pswk=;
        b=p5juIrJUkz7B/Hcy9tsdhavdaZE0lJqioUOuUkR2uwGupbHaZTp8f/sFZA13rmNrME
         IR7EDDKLyonwIqKDqWn6MmvJM2leCNRj9aFg2nW14EFxr/kkMQp1yLVvU8Vn1I7YPHE+
         cHhueKuuI0e8joM0+4i/dZRp7i9tZFP8Dd8XmL3ZZwUabt5tb0TpARKceSwBhsp/DyYM
         jtFXTVDIJSFKYE1f+czcsSZaarOmhvyTZDdMxQMlgsCkNBLZQNRPY17/9y929s6K1Tfu
         4Er5XKnPHi1Q8jDhLLQJ2EjU7kERmUNNvM8RYlFBWeSmKZOrmc/tn3y3YBWqTR+gWCxd
         Dsfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254881; x=1797859681;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEPfaXlEQWqNFlk8wgmzeZtGNRSqD6qh1X47B34pswk=;
        b=WgMyhn9GCg91skuVdJt7Acgp37bAb6q49toTeSQMzRWl9BZX+HlNn6d+JtyEqNiDVC
         reGn01OHOq2QwrvVAYEuamqwIN7Ib3EjVbbw8V3PjdgOKLYobskiyaUg6nroFWSSXU5r
         +8xVJ5cbgYHeszRPYQ3sNHGLZsM4hx0fIPxSlRa4JVHHmazjnTuXUQlQ/0Aoi3fnzJ7O
         FWS8kFEWvT/eL4VdnJU85TtcXDapxElDbrNnTnZJsZjBFy3VVdXkkr1sarywQQFouk0y
         DAJvaRM8Hwz8MnhVpLvrQysVR7ZiNbM4aGLx8HU5thHR2eUHsxAsfgQu0TY6M6kwFQ48
         INWw==
X-Gm-Message-State: AB4q+uF+oc/Nh1pFVEY7BZv5MfU34ufk5Sw4uX0ZnuF5NqM7CHb//F2s
	NneeWjw3I624IHsq6adfDy9QkP3h4/t4v+iDD/kG6jFAFSjewdXLc2S05DpaefvPlB6ITegdGhJ
	F1H1rqY1otnswW1okWIDgRhP1iDFydNI=
X-Gm-Gg: AZFdTZdUv1RI7OX028vrCfdu2QuLwDPx2zsF79/G+gj3xFzkMoFEiD/0Y/WX7zU8HCs
	AHGSazzmz1uOkNNkC9W47A6IwKUi8VDSGKoGwY6uQz84yZsfCPkov+iEPOQcm/g2Q32js/QYZ6g
	p01L+pdNLyztoIhykeKOtT818/1xJoS1XNYG/0PHkmuvkCfYdUCewvEC8LuqZUWpBT18aQMBvxQ
	CQGSMP9r1c9Q+kdC20h+LIVAgxoq+Cpdt0e1CyWMRtgtv6MgzVCkEUqaZGXuwoKmKImnzyLsu1/
	hAhro7/j4/PohDZ/SQJppK3kx/x0RLrJkAYxjPX5tv1jN87A8CLvaWRT/plOScCcbUl6jUgCs14
	Ix0HsyGFrRtBoqOdBdRwlrXUNB302qFKKHImw
X-Received: by 2002:a05:6402:370d:b0:6ba:6fc6:b27 with SMTP id
 4fb4d7f45d1cf-6c36cc3aea4mr3561897a12.16.1797254880779; Mon, 14 Dec 2026
 05:28:00 -0800 (PST)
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
From: Deepak Kodihalli <deepak.kodihalli.83@gmail.com>
Date: Mon, 14 Dec 2026 18:57:48 +0530
X-Gm-Features: Aa3M54qnfDDwNN9OCXO1VGptqY83YDFUE-ZTIa3brK04yFtDrU0_HTk05kjLXJY
Message-ID: <CAM=TmwXL9DGzDMHpZN6-DP18m-ihRkRN8DAyMef9h=Gn18mq_g@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I nominate myself.

Thanks,
Deepak

On Mon, Dec 14, 2026 at 6:30=E2=80=AFAM Andrew Jeffery
<andrew@codeconstruct.com.au> wrote:
>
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

