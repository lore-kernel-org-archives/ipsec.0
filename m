Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806841;
	b=oiaw7vQircrjSqk1FfqWC1fT27ZkhRpx2iCly78M17pqccTzBegeiyqaP6vtj9/BounT
	 V51TPflhsaRcUQkmnWtAsb3hNTNctpDSKA3pjhdmYOClEDrZnlpZkH31uEfSHOLRH6Fqo
	 kURYO+2vmULfkRUNH8BbLENwRZ1xl8la413A4iVA6tNS1Vymmvhj/iQXEI4rfAMeO8S1H
	 +swnTq2yO45B414+L5N1aHr8L/8shKw/QhSIfHxDZQvFIJ3uKZN7ACetVsQWAdmVFRUZS
	 24dRTHT8Q/YfUTHVLoxESi9BNM3N3UMI7ty8HwfkBPDtM9uDwfOXDF1ZGczUgQf0PQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
	b=yGfvGr/nS33cSeM4WK+gnYUhG7FLkyVrhbFiZqPOgBMgaRnxiWmS8ygdL7640L6CWAHm
	 Ta0gxRrxFvzQtadNTFflfiODPMT1JjUrPvtXX40JcvYV4hqcbEnQrO6Qa7wZalOH0K7yT
	 eokimSEE6P5Vr0+SxQk/mgzMcrwxVaZy+ACrWxV0X9wRwT79DUJJpruV3VFbAdJOPruS+
	 W7VxUlqw46nq9AU2/xiFi5oP1K0tzWqAX2Wt5+m2O+NIBkHN7WUFg4zlbABuEV8lWEYFl
	 2KMc7SrEwPih/Ki1zWIhfaV/Tk7w6w0oE3FrVhPXV+n+MN7PCSyhAd1a6pdGuyIZRaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLSfIZj;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A22606A683
	for <ipsec@lists.linux.dev>; Fri,  1 Jan 2027 12:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A22606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdLSfIZj
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1954764a91.0
        for <ipsec@lists.linux.dev>; Fri, 01 Jan 2027 04:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806840; x=1799411640; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
        b=XdLSfIZjsujymqkspINZ4zsUEFOIgsuo8d6xSvbqaPyECTj2BeaNNiqRJNwroPRLK2
         RVuS8oPMqFhhw2jDhtcHTUFU/l5sdSAzI6oS2eroFihhTlGLvNUVAUnv1FXSOhmh7p5/
         apIp/ieRUJUyQINqSVsEuFXQQF4Wn5uJgI7CzIudMlKyOEHOPFGxoSrut64Xvg5bwsMh
         bdc+ZsQPZwcl93n1iR9H8HMTV6aSp181SsJ9h2IAHeW+PqGTeHzBj/OR6GYT8utAqgvV
         Wpn/cfCXEhR6mKkVEFYo5uUFvu3Q4HA3EsEvggKcyl23ATKAgA9ke8kBvqZXuBkjH0gu
         V/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806840; x=1799411640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
        b=ZO/Rcb7xMCXL/U18gWTMOItLPHci8c6XbDqBNe2pUKOnW5Lq6pxK3WvnUMUBw9+RY1
         fzMJ3wqJZvbHJ+W53Iz+NlF/YEeXVQXXzS0LcpxTAMj+B9gWIRFeamjH2FsFM06jOoqa
         wfi/WokAOIFupBIlt9WXYtz+C7SLYUfFogfSijScgCL0zEliHl9TWD7VJM1Xpv23BNjW
         DJTs+QNRwG6glJ/YEIQpovuS0xmzkJe3UfPBj5BgeVg7cPPp8sri+3SV55YPPadU0d0K
         9phKB97jRCGmXyasBl0BISQcXIUfyOVa2n1IG1M1Fr6G479aNN17Boi4VSH3rF1IpGfF
         5ufw==
X-Forwarded-Encrypted: i=1; AL+hErEzpFm0jLDCOGSREXRvLXFojb9LsDgM8Nd5bn/50N4+5mxpwzNg9FRCvgIydHyKXgPuME6BXA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUOzFwUs9TOPZwpN3xS/+x13ucP7cpyqLlJTnSBo27hlZlWPog
	Jd7m9tWqpMZ25fsaLEyTmMxaaD5JaEb7BI+3HUcXS05ZYV21rnWyX2bx
X-Gm-Gg: AZFdTZdw1J4jJTXuDouPazwomaVw2NOhw7Gc6F/fdUp1AUA1MXenUpl7cLOwZOIl2Vx
	6Dx8Zu0P5flUAUghBPXm0SsKrrR4PtW6UzUj48ZevuT+oqPsHY+JrO7qS/p1hDJVN0WxAKvcaY7
	Do8wNUomsFiCLJpFwcuXCsf3RCgPvcVZ3xEw+qD1cwownKoWKDnAKT9orUCgNJcRNwiY01sxxty
	KN4Gh2wkMYbCKsIRvFfQbOzmo9VDvIirBd6D/1x+z38shBoscSgUfut2Md/YWGDW6KGmzrWe92k
	rSjG5VH+SpFw49joG6XEfduaBwKRom+TZL3Nkh1/wZhgw/SyzPVDpahJWJD4X6W1EGp7M73E4/u
	OjM3I6YgISptm6hMj4d/OvlwpYRQMl510IEoqS09YGD/TEJl9PNltPlPBlDPQQFkF8Ea7lTnPX+
	NR/BcYEVv02Zl7qKRBqSb63IpvCTP+XZ3jf3+11BQ+HvGs3J6uZTjstjprg/grqsdTgjE3ejyKX
	ku8IDlRLFu3XiCkYvs2VbO7b4KaNVZpRv4xyi4VCmJJt0MGjaz03X2XHCiRdK1ErNbAb4tp0KKs
	qPMe9V0Bgu+/sk5jeo3fpsO56kliSEdOO6FBz8ADEy89tvOiVSzWidyYKsJ+zNR+9w==
X-Received: by 2002:a17:90b:2f47:b0:3bc:34c:e220 with SMTP id 98e67ed59e1d1-3bc034ce506mr20460178a91.33.1798806839977;
        Fri, 01 Jan 2027 04:33:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm31810536a91.0.2027.01.01.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:33:59 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: iptfs: don't edit shared skb data when aggregating
Date: Fri,  1 Jan 2027 21:33:53 +0900
Message-ID: <20270101123353.985-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261228114711.779-1-sbfmt06@gmail.com>
References: <20261228114711.779-1-sbfmt06@gmail.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 08:47:11PM +0900, Minjun Choi wrote:
> xfrm: iptfs: don't edit shared skb data when aggregating

Please ignore this patch. Commit 3a27b953b487 ("xfrm: iptfs: don't modify
skbs it doesn't own when aggregating") by Andrii Tereshchenko already fixes
the same bug in ipsec.git. With it, my reproducers don't trigger any more.

Sorry for the noise. I had only checked mainline and net.git.

Thanks,
Minjun
