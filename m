Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB4D8606A31A
	for <openbmc@archiver.kernel.org>; Wed,  9 Dec 2026 22:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl9DK7150z30Tf;
	Thu, 10 Dec 2026 09:16:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::22b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796821657;
	cv=none; b=PWrUowr2RzMHgxa4DY+R+TUAFBhgashgz6c74a7T5PjET7hcCNOVJGVlegYJ5Kh/WhIRHuASlOycR+butYEobc16/8EEew8xnHHLl+fi/d88iE2EZ/7sjoGQ/GzFpPNZ/WZB1RWFlmJ1IxQ4AGRy21vRMYGtAPmhlOy6kClQ3bM4FggzTvU5comS7BNys7uQ+1I+d7rIraT3uaRuh1fVA498QGAG8Rt3YASvNmoH7Abk9CHO33z7gSn2tFq8acxv0lxBT/E/RtHvEKHbsz2lqT0tL1AQp+ntCzKwrb6Nb6G+n/0L7RB/JHcKM6Bxjtd5dUCUF4NB4h8Cmw10W6jKiA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796821657; c=relaxed/relaxed;
	bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=AKllnvHE8wMLMsswFt5jey9xOnxnUmoDrornZjY99mCDMthCcpnmIHB2V3TMGHCP/o8ioxIuH/Ku3wMpBmMqyifcM9GdBfz0EXM9zoSia/Yb7n6Mx+2+UtvhvYFSkGtm49TQ+Ho3Mz6VHB00fhNuGVOR/Pvmlxil88FGkXdnnI3098wmQOMlX/Hu7MlcRWgAKE6lsxFjHlk2lXOX692CnT08hNJen0+FAricuHfQOUehAhtuNhTHUjU3JEwarlnnuPaVKffMx3ouVWQ5ZW2prvZgYs9rLGIwpL5C6Oke8HXvscBrzM1Db8GU1iay2UEADpsuJVTjVOnOh+jAPlCJsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net; dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::22b; helo=mail-oi1-x22b.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org) smtp.mailfrom=minyard.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=RmaAuWZS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=minyard.net (client-ip=2607:f8b0:4864:20::22b; helo=mail-oi1-x22b.google.com; envelope-from=corey@minyard.net; receiver=lists.ozlabs.org)
Received: from mail-oi1-x22b.google.com (mail-oi1-x22b.google.com [IPv6:2607:f8b0:4864:20::22b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkx2c1QYLz2xLf
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 00:07:35 +1100 (AEDT)
Received: by mail-oi1-x22b.google.com with SMTP id 5614622812f47-4b28d7c729fso445968b6e.0
        for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821653; x=1797426453; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=RmaAuWZSPAHye99AbEHwdbbUzOcXYzXEY+dBfHi4fESyuQIIc7XsZPxP4O4AtBRzaA
         Une/YENjritWOQ3G5njktEkutjiMYF2PlarGEzNXPJ0qyzzf5sZkvy9LH6JWAMn8+iuO
         gnqPtNsxUWTGATgWsHG0dhwTW0sRp8XEROcr+uITmZevlu1PDrGBOEna2OgRwd8Nh8eI
         u2/Dj+Ri9lUBwybPGDdwzAkkMkPn1uE4JY0qR92MzZwHG2qZGDVnRSmYfa7Nm6VXgFIt
         fFuEqo7fgYwv8YsmfKA3F/c+YPUngPRzLvQV2sR1mjxYFPRQhIAH31U1p2SrN+8csIDF
         cPXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821653; x=1797426453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=wrdHbrvas7OGU6fUTTW5GdGok2zpe/K4g8/J7SKhFtwam8OKh1v9ZltbT2eDNXkQxb
         Qqdz10gl0sKiwIoK7KT/Rbq7jvR/WnRa1GkSSQMNAKZnO+O4kDEKaX5algBtERTxH4I/
         G4wzOqHX06ACbMfmmjIE9y/J1MUV7fvaHp8R5GnEXm7AKgkv2Wo0Mpxtu93U1VOQX8IW
         JcBuXYGpOVdD0ppnfIdY4EL/N4x9w4yjCyocxRpq0qYguoHgLTfDczhtdwGXn8STMh2E
         +tmT1eEdRR9zbI9aKbBQFhcRqVztREH7w6cxGayrOmkp8s2jQnZ6+AV0y8JFdJqNpxo+
         9dXA==
X-Forwarded-Encrypted: i=1; AL+hErHr1vS8wxO4JaymVd5yhY2zd4rhtIOWbEd69xXRjEm13RevA8VsWFu+RxQj4dxNpNTLzzmYANOU@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8pBzioSqF5GftRGkFWBRwNKS+WFkaat9NcvP8Xnd0Egj4jtz7O
	Fe8BHnFZ7z8UCwIXX4CnxizRHy430qEgQx+3/beBu7cn0cC92gZkVZmkMgPa+2BRFAXu0HCUlEp
	IOJIZge7JcA==
X-Gm-Gg: AZFdTZcH0QQjykYX9sh3MJc6u2/atUmKOFUaoiKmeURYCipN9gc77UoPI9Xkcpx3tLS
	xR5f173M5yktVgwhhIoQ2OoJTykq883OW0tE7h+ko02lB419NcJCovWEYG+T8EN4xLwveMlDFnu
	9lqDlhi+pjJXHxsLbSaYBW4/avRryJv5uhiAADJvAyypmV2XIbQvyE1lqujWS5cENp12xNW3MqL
	C7sGuWCo0fEH+drVX13a1H9Sst13o29pDx49j5r2IvahAMRZQ9z7MWietFPMsUGrp4ZYUEJBdO5
	2E4KC3XoQbu60HKGrxyFB5wrKxqB9eEhiBnRQDliWK+moS5RXFBxEjvKzcMLEA0PiC5E/F6raoB
	+GwI63fsdjiGbW1Nh3/BcF1kZXev5sd6bqdj3iZEo6M3th5E/3eTLA+akHd1rnjGEVh1zVj1CYv
	cNX2U0sg25uYyPo36h+7l30R/fINAzxwcREvQ4X8p6BMhfGN+XPl7lPTuspZximHmkAmPwAsJRu
	9MGiXljOtXb4cNVplJSmvpcPNwmdz57c5U/xyySqfEK9fxWi/Xt3rkGZENNvIeJxQJXHeJs5t9h
	bO5I3pXldgRWB2MuoNRS16PAMrH2rHZxA5z95mGfl6hj5gxjbGI8q3SyrQuR9PR24Z08ccHwSDy
	CzyqKrRjesU1ODXJlxfDpuDG74GEXzsKJRVteyo/gKZfiYNBDhPLdEkrn8EDYyeSnP33Nnw==
X-Received: by 2002:a05:6808:4f5f:b0:53d:55e9:246e with SMTP id 5614622812f47-57f93f3e89amr2282732b6e.61.1796821652921;
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm1638367b6e.2.2026.12.09.05.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Date: Wed, 9 Dec 2026 07:07:27 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open
 files on remove
Message-ID: <axlSj8mIi4w2cTBb@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
 <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:24:04PM +0000, William A. Kennington III wrote:
> kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
> frees priv and its buffers via devm_kfree(), even if userspace still
> holds an open file descriptor. misc_deregister() does not wait for open
> files, so subsequent read(), write(), poll(), ioctl(), or release()
> calls use freed priv memory and a dangling kcs_bmc_device pointer.
> kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
> priv->lock, racing with IRQ handling.
> 
> Move priv, its buffers, and miscdev.name off devres onto a struct kref
> acquired in open() (serialized against misc_deregister() by misc_mtx)
> and released in release(), add_device() error paths, and
> remove_device(). Serialize open(), release(), and remove_device()
> hardware teardown with a dedicated dev_mutex, and gate IRQ event
> processing on priv->active under priv->lock so release() aborts under
> priv->lock and remove_device() clears priv->active and priv->client.dev
> under priv->lock before kcs_bmc_disable_device() releases exclusive
> kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
> removal, wake blocked readers and pollers, return -ENODEV from read(),
> write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

On a cursory review I didn't see anything wrong, but this change makes
me a little uncomfortable.  I'll let those who use this code comment,
and I'll do a more in-depth review later if necessary.

One comment inline below.

-corey

> 
> Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  1 file changed, 130 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> index b303d5929..345c8099a 100644
> --- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> +++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> @@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
>  	}
>  
>  	if (count < data_len) {
> -		pr_err("channel=%u with too large data : %zu\n",
> -			priv->client.dev->channel, data_len);
> +		u32 channel = 0;
>  
>  		spin_lock_irq(&priv->lock);
> -		kcs_bmc_ipmi_force_abort(priv);
> +		if (priv->client.dev) {
> +			channel = priv->client.dev->channel;
> +			kcs_bmc_ipmi_force_abort(priv);
> +			ret = -EOVERFLOW;
> +		} else {
> +			ret = -ENODEV;
> +		}
>  		spin_unlock_irq(&priv->lock);
>  
> -		ret = -EOVERFLOW;
> +		if (ret == -EOVERFLOW)
> +			pr_err("channel=%u with too large data : %zu\n",
> +			       channel, data_len);

This should probably be rate limited.

> +
>  		goto out_unlock;
>  	}
>  

