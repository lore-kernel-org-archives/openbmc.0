Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70893606A333
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 09:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeMZvUr
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jg9380Kf8z2xrC;
	Thu, 03 Dec 2026 20:55:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::630" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796291699;
	cv=pass; b=PVNHP5Uujkrcc4Wl7xaVoCptSJo3HEdXggfvn//WUof6YXXOKUecexTCCs9gV4EAvx3tBH6dd5vaX2d//HFtQQ/J6vpNBtmM2oxAvciymQTgo95G4beQ8AwExgi15lGrgye1HmEp+N/XNnPVWLCiUIW/dtFuQ/IG6Sn/wBXW5OAZ+hsrwKMaVMMLd/gwVh6WM3HtUTc6LNByCCUWEqtLMMlkDt3FXtEJmF9zbIwgGcaI9i/1iLzjXn9aeunIInOxl1m3ElYuNweaWHlYSLA26Y+/3zJlp6Y/h6KKnADL9bIlKDqIT6kRoP0l9+mbpY12lsqwkaRyPvxy8nkX4YbYhA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796291699; c=relaxed/relaxed;
	bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ZZ4GCyPGCnMn8andHMUzFHJ6LwjNUKmtOLwm4pSOCb/qM5LtphlydUMChkRKeznVOZtkiQDvzQybT7l3lLLXreLJzKiWuaX3wUsL9ZuXvux/jyfh3VuPlmKwEgDHFcxqBCh65N1kKxtTyQofQ+8bMxwjcuHrxpznGrDzM7tU4o/7vNClNeCxHKHq5dbNSI55iBOtdPQwzTA+VMDERegSDzLw1dXnXJ0FZHKdWDR/GZohi4P91WHJD2ya083TmG2OFG6o/pBt7RDNTGvxzCN5/qKF6pvBG9Yv1+pNz0g5I0qa5I4Q9qz0SZNcbQon1OJQJ/EzUCVFubitJCbzHOPprA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeMZvUr; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeMZvUr;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com; envelope-from=tmaimon77@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com [IPv6:2a00:1450:4864:20::630])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jg9362SVPz2xL4
	for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 20:54:57 +1100 (AEDT)
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c51a14bd405so1158362166b.2
        for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 01:54:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291689; cv=none;
        d=google.com; s=arc-20260327;
        b=c7Ox1XUkm0dBVgg2H0zbZYZqAe604DApDjfONFkKWl+kIqMq/iGiRc617gpH2dFo3V
         MJqCUQKK0n9QaNIBSfpFyGmWQoKbv8j6qvK6VKvgf/6uDUslKE8n/E6UkIE6iy323zkY
         csPFTUUdhlJrj909IIpGa45lfUdyOkolG1TBvXFoQmj9Gow03V3/K2iXotLcWv7sQEci
         qNPhljbJ/GE1isDIyTTiI0UEtfy3msqrMAQttfNFn9xbERCrEZocBhQAL9bu3pgJckfe
         ggGN1aKchBLsvN0L6VDxJRAMJxjDsMiurKS4Toi4FbsvuwCh5jd+Vyg9bqIGN5DLahyE
         BdSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        fh=l1Iq+G0oUxXUOuLvUnsPmuZAR23ovInd41UHA+P3l6U=;
        b=cBst98IvRqe+mR8IZnER0tQ9IKXjv8w7G6nZa+5grtTdcCG+WFGSX2WUAM50C0Q+lM
         3UUs1LzBWoVQYbd8tLQUbKSqdGB3npuQJZCs3HkO7q+XfJCTX/LqpbaK4OwqPmEg+r0+
         HdUh1hbYRd6Y+lj+5+hx4Fw9Dny+Y9W0MtiOjG8IqY1bBoH0m0NDeAILLdwdDZYTYa3H
         z95kt20Ruwf3lQiGUy55c+vURl5StvByVC3foitbU4U8ls2pV6fBNb8KeFpmAIvkrDAP
         Fj4i45lE/RdDJ0pRF/Ke6BassJx7sgGxvisLuhSKdiKmhULltU7ry5Z2A5s2Ib1HBNaG
         MEYw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291689; x=1796896489; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=JTeMZvUruiZFnT2vxfTvbx2gGOFrmsc2PwT0JYkiuzj9xLM5uDcKFvA4OGDjEtV2lA
         EWiz+eo/l1/rJ1qZVXwRyJQx3RuDKIpjHy1S00909La/fjzWuaDyaw4bMqnhZ0ZA06Vj
         NAau7v/A0BAcEe0iDHEnZyF+UfiTWhbrMeC49LQiMA6aSFbS7CGRle71+CqR6CEb3qFE
         8s/vS5IFhdhnAwfrfzpAMNrq44RKQDHFzv2n2b/uNlx1RmNZRso87xeG1y/RABvBpWG3
         MAFCEw9OTElsdUdJIpWLxcydo/qlDf/75k6YPgDoKeKnrD6xCrGOREuTqwDMd5Rtxu33
         SKOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291689; x=1796896489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=Z0R0JsS6e1b/GKgji1AiercZXba82qZrSJiN2GO7FnFre8fMCVrkbsh1kcpSSJJqGF
         wAwfxnIxuIO1PeZvnYhmIicMD3Ej1t3mKYA7NXr2vTAXFEZ8iLdU080JT7kMCOiyZ+uR
         0kV/h1eSAMg8CHx4ja+mdLKjfjFA1AQv83nzeVnXP+LrDILBScCdPepBxiSZWkw5Cq05
         Sj/+aDTr44/DgPPVYejnjr4r09r0vhYiKc6mtgp2jYRoOkcp+96uU99NRS2le+E3RAbA
         qk6jbcPZlgw8kSYC19hsugbaWvIxkmcPjQ/XGCd+5GBwOnHBLUPTKw3YKru4uKfm7YYn
         OdEg==
X-Forwarded-Encrypted: i=1; AL+hErE/BBG8iU2Skwrk9Oy/UtFyOefoPPfrdFJGMCNnUi/MWLoczkwRGm12PBuUws+mDksE6uDrdqq+@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8ypc0q8JLHSdFZHSkxiVrccU1UDoGRHXBb7VUfBJZ8+oKygUZs
	Kd5Nxcuif3C3t+BoPeXSsbPOlkxJKttJ1sTI3J5tBdCkGMTmQ2ketgx/yTRE1YBLdp2zApK6dcl
	0H+lxMNCnA8HsFzsqBXRiymsb/nzjs1M=
X-Gm-Gg: AZFdTZeckuWrO5/zkhQ58L2LRBIV4qIc/TyZkECmMNUrnh/LCxYM4Dh4xKI+PUjVsAH
	n3ouA0BbnAjtOq8ThhiKFwW3liYneAgSreEzv1fxT8qkyMxtijviqNjux/KHKZGFvUZ4KgFVOgJ
	Lin7awz+8p3fGJXzELY8hycEzNYbYwl24V0oHTOC6d+EzxmRQXU7TeNnGTvvXhVqMYZNQM4yTAL
	PlRZHjunooXVhLPZVkscgppIj8k8sa9SqQvvY54jv783f+ny66EvULgyPliIL/ULr8G8/vkM/xF
	mnbb/aJXRVNxFlGoj63RA/nl6I0wcu0Mrp/1auLS7WNm3StPX0UWRf3RSv1yqqJrf4LsOH09nXn
	lIma1+h28q2rOQZCdAMYP4if7a+SOXPiTekXGYuH+ZUgvomlF0dqxr7gJL8s=
X-Received: by 2002:a17:906:7d4d:b0:c40:80eb:c54e with SMTP id
 a640c23a62f3a-c513a47e0c1mr2731358266b.4.1796291688966; Thu, 03 Dec 2026
 01:54:48 -0800 (PST)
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
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4> <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <20261130214633.4152707-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 11:54:37 +0200
X-Gm-Features: Aa3M54oyadDObp8UqO7d8IR_a2c3WQy_Z-iT7XkEm79T6vYGl27M4dABH8XUUlk
Message-ID: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: "William A. Kennington III" <william@wkennington.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome and William.


On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> > You are explaining what you are doing, not really why you are doing it.
> > You've got a boot firmware that gives an initial state. This is fairly
> > usual and we don't lock all the clock controllers down based ont that.
> >
> > Why should the kernel be unable to to touch these clocks now ?
>
> My bad, we have been carrying this a while and when I first glanced at it
> I thought it would be a good idea to just send as-is. You are right, I
> don't see a good reason to keep it.
>
> Unless Tomer knows of a hardware constraint I missed, let's drop this
> patch. Thanks for the review.
>
> William

This is a platform design decision, not a hardware limitation.
On NPCM7xx, BootBlock is intended to own clock configuration,
including the SPI clocks that feed the FIU.
BootBlock selects rates that meet the board and flash requirements,
and Linux reads and uses those rates without reprogramming the
dividers.

Thanks,

Tomer

