Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86938606A31D
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 01:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk1LR4L7mz2yDD;
	Tue, 08 Dec 2026 12:18:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::112a" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796692687;
	cv=pass; b=L11GVXd2ZxzUnWS/H5veeOfE6GSG5iwIHeM+0qmL2uDvTWs6rn1ZEMJ7ogs2xzbY671XHakOTH2qc0yKr6/CEx8S51lNIs81roDR2/wlfKeCcPPIYkXLbvdjtEvx3p6Q8sUV38OSsZbDMxWAP0gPa8vLJUB2l5NGLNeItoN5vIysYxvxaysiOz8AxN30qbJqapmysGx0MtOVnrdy0Th+cEvxfa6eWpV2NNnlJGWxZOpuxH3rJIu79UFwnndyxaCSoDo25KtGCX7w9o++iWvogpOMbHqbWCh3R1r6y6rewtNBXYQMM1ildvbLVwY9EQ7KlZ1unRUOA81Ji7Xeei9crA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796692687; c=relaxed/relaxed;
	bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=dM2JtjwKkCCKYIYg2ObMIbQZ55snJWXwXMsij4lmvgd8gGGnWVTi/eTdm0KilGeDhEvo68CruoDLe3Bi45whifqDFWvHS9FJ0dg8UkZMig/7hDuL/aWWPZJr+jmozMuIYKC8Kl5VEr+mqFULiWbFckbrQuN8PhhJv49BCtieZHSYaY5WRP7IaotqBlCMBMldEtgbjk2JuKM8Nn1/NT0tOhFyglsC2AjSJ4Q20aASUtNzgXcbWnxfvoIYadeNDzDrf7s9BMXiC/gjxP3WTZ3NkPkoZ0mgguEvVIqwiAkXjHrn/jjQnCsRNBviNDAosZ6R6WoBMYUUMMS1ErHp9Sybmw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03XQy1gN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com; envelope-from=prasanth.padarthi10@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com [IPv6:2607:f8b0:4864:20::112a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk1LP71hxz2xSF
	for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 12:18:05 +1100 (AEDT)
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b5c0d8a835so44200767b3.2
        for <openbmc@lists.ozlabs.org>; Mon, 07 Dec 2026 17:18:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692683; cv=none;
        d=google.com; s=arc-20260327;
        b=LZk6hnl3ACJ4Oxgr2u7pcM3gLkl0J7DlBlkeoD/N4RPgKm4YUJO1FRMJwITHzkYfOy
         qPCBqpeUvHOBbWV7k1XFVnsppIxxHvZmUPZaYqsbi8ES8BLssm6F86qz1bne0cyUemNr
         pAJYG2ggmXDSgBCw3VJhddDOtfodop1wO/9Ax1AV/sZPdYm2b+dQ/sm7IC9t5s8kqX1o
         TYbByBRdDTP8fpI3Wcwm+40tuXm+9pOiSV3W2Lgbj7YndeG1zslW4ShImbJdC+9xttSQ
         zbM+lNOmrOjVO+DCfOb1tIj6X0PNas9jck0yDGv7EWTP/pvaNrYGVCCS0PiCppYouWE5
         lhXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        fh=d32WruuBtQYdd6KclZ9odalSuIGFfYnh6LeSIr3NzT4=;
        b=lemORUSmAt2GGnXRieQV7DW7cLwIODRpl4koCFbqdQyta/tEd0QbVQAPYEqjbjq3ug
         8srW3Rm/zCkNjB0/qH/8zqQAaIzOpssaYDZES2wJXYBkL6infRFfAgvplhCTnZiy2d78
         ezXzTu/Pres6wiSXgTF8Fr9tjGiZTtMrSKSrcUL+0jK/pC9kXPtYkSeBUihX1Mpn1dRL
         Qm+MPThIh35zZOa/QpwpByEBxmoub+Gynvj3gkyPqL+moHVkho5GcN8UGZMQC46w0uxt
         0KvrhlsOq+KU25wxT67L17eUED9ANOvRASVjBLl7+R5+UYx2jeStYkzqKtvax0K6DHv7
         qw0Q==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692683; x=1797297483; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=03XQy1gNPhiQUw9I64pKi8EaEetzugmb5MT47Lp4EbX9jtMJiDEaUnEQ6LqscVyotf
         3H+mX/rBUmobgMuso1DLDzv6cFp7vrlFPy0/GkkkKYYoufn7dSTZGpiHuC+O2CWOMlWe
         ZBGnflplU4NU2MTDY9TnU3AsBRx4lNmuQ+1thbEgl29/OYzccbxLFXs37t2MHPj677PJ
         N+172+q76ep+cy5IvLJzmrIXigCqFipcPUNarkAmuS6rFddHlxXw2Brn/4su9MT1vlFE
         +veJhxhHQQzBpAMIiv1I2v0xxvaMRCOuNOURr9hwUidB7WXMY/2GnWlAKc43Eg6my6w4
         lLZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692683; x=1797297483;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NeuorQILAVPgosWQU6W+4T3J4ODsxNw/f+pM7mT+z2s=;
        b=QSWKQrlptHTRe6EZuo6dd5GxK085i8PceTDRc81i4+m3LpJYL9RJPjqB0qhLeXRZIC
         ysudGFlEpeefC5/hrIhzyT/DEmsftvQcSE2p/rujB6HnPEg2PS9BIA6XxMJ4A94AJ4oS
         xy+y+9dbPC7lLsX999FtWZnTuNZO9b6tuSZuloRMksta3NPIDNdA+qhJd4YUy0xkHmn6
         2W3cTm/fRj/MIBEhj7gW8Nz+ysxIq7On3mu8ExLCL6YFwzeBwsTDLPt16bkWgZOncZNr
         vAIqeiwDg/0tblbD2HBg/ZMp7VmUMLqymJieWFUoMS5KZo6syzr51AzVsAsJLPJb79ox
         jfLQ==
X-Forwarded-Encrypted: i=1; AL+hErHFrNNPslDkOVBOsfYrBNunGz9CZqCuAwK1X/AgqtX0vaSztlSv+rEH2nv6Dd4dZJHiXfWRle7q@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHFzV2ZQBqVvhDO8AO1z9xQ/2eO4JQcIy0Jl0N/HfQhm28CJFuY
	4BucJz90GeVWv/7SGLmIg5O43TrRE/eHr8HSBaAyfBotYsWbIkCaUaq51ifPt8MJISgkRPy1DV2
	GNpKgTFc5xUc02GWHNPJNMoCtnD65UdA=
X-Gm-Gg: AZFdTZdULQJR1vnn2dfIKIl9iRi8P9EAJsEuqDx9qlvnVujxXo8ODS0ss+1SOA69E9K
	MN7uxVHCnZ121jt6MeftbtBYYsF3EhioZZSMPweVSfplWURh4d952MPcp2HjtE+RJxThS03QSYj
	zE4p3bD0tpsua+e18lf2cUotCbixCbTSaK6lCTj745sqSA/Ioaxl7Oqo635K3zv4qG1b6AMQ3kc
	OxaivMv6yBVjCISCOoAIKqGRiUwb5wpdfLt6oDAvyJIWdNYHn/Lpo86dq041pfR3guUD89sxOZZ
	9Cr+FnRhKjxI7TE6KCf+lP7l00DxixBbGYLW4GKVPZxrAnu/b7CVjMT89O9ZRCg8HCTZg5v6hcG
	f8eGBSiTQtt6XLdwv6sqmfHQcBmTBscrafG9ZxXc=
X-Received: by 2002:a05:690c:6383:b0:8b4:c9b1:ba6b with SMTP id
 00721157ae682-8b660d4a910mr57487027b3.23.1796692683531; Mon, 07 Dec 2026
 17:18:03 -0800 (PST)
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
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
 <20261029231339.9497-3-prasanth.padarthi10@gmail.com> <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
In-Reply-To: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Tue, 8 Dec 2026 06:47:52 +0530
X-Gm-Features: Aa3M54qujuW_liqPN9XFEt2evc1lbuJIFrR7ANW0LNCrUweTxMkBVP_berQZOYI
Message-ID: <CAMFFDGjtaDjE2bTMBomcbAue_djGg9RKDz2T1BDqW47CiVh8YQ@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: joel@jms.id.au, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com, 
	tan.siewert@9elements.com, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, openbmc@lists.ozlabs.org, andrew@lunn.ch
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thanks for the review, and no need to apologise. You're right that the
cover letter and the patch 2/2 commit message describe the devicetree
in prose. For v11 I'll lead with the platform overview, the use cases,
and what's motivating the upstream work, and keep the technical
description short. I'll add any public product links as Link: tags.

Best regards,
Prasanth

