Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546571;
	b=gUxgXgabizHMX5LDpoIRIJWBom0RHow8dv0N9siroThuFULdMGMnAM2wqOmMT+ypqXut
	 CDWIHs+/oqhoJVBS1Y7gW+jBcYFNHH2EL5vhSSCj76iTCo6HeDx5pKpxmNINVPuEmEccS
	 i/cXrk1D0jpU08TQ2UCvoA0n07wtA2skCGtOYqaAC087NOZHhuX2Msk4K19z5UcBt90V1
	 Uf1MaxYu2FwS5X/zI0Jjl1V7zw26dJHPqNn2hZvkSEUz8Ci2Mw1QxEEx1BD8G56uL4n0z
	 RQybGJY9yjRg/dAfGdhAJp1gQDFdCHDq4KiPnXHSW19XaEAYUOokj7cYYSm9ROBMonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
	b=cGhXx3ZcfQdMBKNVME5tX0p4COkRRJs8XeUq8HDPpp3jMYopH4tVukxSm9Yb07BPaMOk
	 gbQshn4oSxlbwXZfY3ubhApzJWp+12Ug4e0wSCp0scetCBOJzdF1IP/pRtm73M+BniNPL
	 SIQhzV3QeJ4pmQjTjdTE6hIdk7NWvClz7corM0CthpwROehvkX/EkIzCYm8YfxlnUkdYH
	 6D6vInCv1mFKOYW6EK8FuEJirMxzH5H3YLzFozTEAHTDNdTjt53LJAhkNcHGaL6agymQ7
	 tiSkLaugAhXN7RiW051l3G9bmKF4t1CnAjxTwBGnoig5W99jXHm0mq1CdOSRsGCV5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJ1bFNWA;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D0B606A31D
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 22:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJ1bFNWA
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38751528506so158719eec.2
        for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 14:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546570; x=1798151370; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
        b=sJ1bFNWAc1Z2LqvaVW+mo6rGk+Hup4jYRu4ZVIRYwHZAe+l8JWwh7qCCYtrrpCss7Z
         WkE2iLukuyB8uMRWNRM5atHFWucGke5c6uZjOnMBhb30Db2Cd6sLfce3Illp9Mdk+DS7
         B1g/Ec/hh57jrbnY31f0b9K+nHG2eVO2i2E6xBz+o0Zla8xZw7GIbLfBLjA7ARaPc05Y
         MDyvJxUFooWPiOTz3ThyjXsZ2lp+uoPmbj9mXduifVejma5M2LOGRhmLlhR8LFNNV/Z5
         TzuQ2OO7rDrVH56ltPcLbnXHejryRrFEZVFKHesTE1inzQJbtzhn46+VKEAKOmy6oQuu
         pUww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546570; x=1798151370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
        b=0ud/Z0qAvzA3z/UQgF+fkXy6xPS/uCSyqG6inkSbTBwBd9F3sM9Tfs+mPFC6f9ZMnl
         y5V+dtzTrOT0MxqPMGkYF306XozFSWr5GAcsHnu6O6RLRq7eDGhT6e/T0vfyYgde6iAg
         KQsEFH3VezNY0WjB38rDCb9ronjebY8PlVaGmscWV+XBLZRYMzHlw0emgdRHiVaLt44D
         UtDBoLzJOl5FLds7R3JOHi7WUoebACSeZHbY5VDfDf9uUghbacxwfV2nVDA42wOkkbYC
         dXJGrNknVWWFAHlAWfuFC6XBI9WX8sFnfIezwxMrKQNSkRhmYMFXMEAeqBBL3ai06pjO
         rnaA==
X-Forwarded-Encrypted: i=1; AL+hErFlAOZfv9dwSw4r5+NO2HaldhmzoP2XUS5HVDveHIKFOrpyeSQ1e+/uceNYF87ZOqPfSmVulg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNWGb+MFquQ83C7Ksueb3/IltqDB2osh+Y2V/tzUk5MtOkgsqF
	BxhsWOUHDVFA9QEo68Pt+MS5md9WWJ9+18i3CCEGaws21u/Z6a9zTKS/
X-Gm-Gg: AZFdTZdPk7k2O1Cm5fVTSNN+evlSNRP1l75ji/sUJtGLcErWDi2mj2epQd4n7oHFfbk
	iC66YzMpfjB4TvwrQP70sT3RZX0C2uBKnetPcBo2qheuY/KQc1suQ4W/nGqCVyO3A+oFlEpnLJb
	1GX4XQT2Svqe8esz1zo1IKO7LNUymz3uyg+jlvmf+zAQWLJBKD4VYPFArI+6a9DUQrVJ5SQzIgA
	UEBPXvdjYyzwkWpy4TFIjGNkhoeCkEOWJkrjq2c8J/+Wvy09UeWagPrIk5H+XuA+/zBaz24PsIA
	M4DxFLv0W3WP/g8vHxUqbWxoTk5F6YLxhSzCP75c2x4RlQHAIQixQWVz0nwnC3Z7EJsILLXq14Q
	d2B89vEsVCTJaxDsc2bhPtr5CzpjJ8uCmx2r9UEYo0dl3zjnKmXmfpD7btoSkJ8Z0c7viJd7pda
	TIt1a6kRA8eQo3K4JXWP7sc04dTDMr3onK9ILhmEl2OMFc9rOmqLdT/BI2L+xOrn1AkYxf9rdum
	9PGFi3JD9JMgIFRmGHBNysMH07gXZUbCjdJae33USFbqa7gcvD6OlAqADDCXaSHVAdXudkuVqpB
	48hS2ib9Oi+DiOCdxClN9FhohSV8FBbP9rAmNIRq1vg1HKL+T/KESztDxPasKcOQkILXVyrxx9Q
	6p05vxe4JP/QV3lRiyd3E4fMkVhxgMdZ7o5aPvQRxl59OrpyrIE4r7c+a
X-Received: by 2002:a05:7301:618b:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a72596e6cmr3673052eec.2.1797546569993;
        Thu, 17 Dec 2026 14:29:29 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm24283382eec.1.2026.12.17.14.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:29:29 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: Re: [PATCH ipsec 0/2] xfrm: fix BEET mode output writing past skb->tail
Date: Fri, 18 Dec 2026 07:29:14 +0900
Message-ID: <20261217222914.131286-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

Hi Steffen, Herbert,

Gentle ping on this series. Could you take a look when you have a
chance, and let me know if anything needs to change?

Thanks,
Sanghyun
