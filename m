Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429029;
	b=fis5j3DiL8E+1MEtVgXWxLnK9zClXgzVMfAeacBTMgrDjNl5SQfmneevftjSP9gl3zvX
	 kON4wJpauSDZj8BqOTNmEV0/kXzaqHCWFjVkk3dGYF0bb5VZtLgiCGFXiBjONKV8ylu7Y
	 eq+cmVezA2Qhf7hvaCFYBegme+uTEQwhRvV5+AxfG59Slxs9mCINRpg+7PtZEQ/H4eTKi
	 kx6X5ezgCXmusTtt6DXJm/V9stMgBVJpJOWdfTveheqO6tLoP+QsKR2/d4eAiUpJSrjAv
	 3W8ecdXFiqDC/qVryYjz7OQET+onyWCKsY15B950KX/3JkX+gpKer2F0QceU+ftwggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
	b=AAjtdeIv1kYf5uy4xzSRoEhI+ZS99q9O9leh8V3TFslh8aR0u2gnV/tf3b6WAUnekNBw
	 XGy2UaLSWXoBs6kzLT9tD8cqb6eE4e/NuRiKPJNYmMYd12hHYzM17nyyQ9djnPKtDtQc/
	 1hv96sSpSFn/OLupXM0zIynjs25Ht34aTIUXxknq5IYVDtnbi2n6uQZoPclOLkR0kVMz4
	 R+UiwyiU37Qbv5C5pLD075Bs9Aht3iw1gEC0tiHd4i/JIKr5UWflS3icuLC5HzohbJdUg
	 BSGrjmnUE5XcQahsG82zGidsg3NT035eANJ9mWOQuwF/jX2xfsS45UTaA/g+oiMp4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRJcdjA7;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324B6606A320
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 13:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRJcdjA7
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so443315eec.0
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 05:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429028; x=1798033828; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
        b=rRJcdjA7q1XnqsU/nmVFm2I9G59atDTLk6OvnoFoMt609Wk32PVsDlsStgsYcKKsQy
         AVXWL3R9XhxY0W/5MuwONe/FOI7+g+x1Z7PM4Mhf3Gz7bnbJhEEjMpAkPRa3DV+ThlhX
         HlR5DjQVfWeDCbxnrV9JJmhtCkW7mVbFU55wSBw30UWC59dq2KVlz0EBHOk+RrxLFsrh
         BMBZ4CpzvUKe0/krCSyUYtqrgtvKAo2BXoA2m1xKl2JmSdyi+Y+ZD4vBoEN7TDsn29GN
         ly+t/oTPq42l++Bw2f+nIOv+RNWbLBdzrOZexXyD9KLUD7hm8fDT2houKFvHEEccPGyc
         +gPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429028; x=1798033828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4UB4KiJWqnpRf7gSiDoa3iOlHZ7IZ7AGJhzywvwJLI=;
        b=PrlIiLt6yVp+9Qa7MF7uCdPTK8KZbLB2eP4YdjjZ71XikwCM30UZjs6OfKqUxYgWXq
         J7AQPO+O0WrELJiRVAkMpaEG7cXP+qdaLVrEiEmOBWI3VrHBGqiCVVpy+3gXpNFiai/I
         flchfDgJu8IWYVnC7M0bpS6On5jEpcEcLedvhf4mORQOrnQq8AXPjGf4GK0iqtBP8Nwy
         cf3NXr4WnFfnh/jK5Uua3h6OMrn9eF+xr7Hi16ohW9LEE6eIkJRHqS9gUqpnTcwlUZ0S
         hXCB7F6oGXZE2FfBi9/a74qHCXlGEPY+wMvT0Ktoqz408f5S8DWjaHjteM4GeumI2yxq
         Z15w==
X-Forwarded-Encrypted: i=1; AL+hErHgEhnoQZHf5vb5vlYKBebFBjXHIuoEXHE4frDEbPbfIuju4NIR+oZ2QZ6iDkW00eOk8hbQjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF8GN/v6BYTcvyrFEqMg7F8g2CIBT1JORtQhQ71xGRkr5gCdDe+
	/rGKnhTo1VuwblSFmfMgaBHa9iGwaM4hSZDHcpNs7w+HpkLZKcfX1Hb7
X-Gm-Gg: AZFdTZcwuSIgMeLccCvYB2PZVyYucVkJOTF4U+wdybv4Lq77fheWkpb5izKEvzxlCeo
	+RmlQnVViIBigq8gyQLlM+m01R4oaBcu1MZT/8QzrJPdo9RzomJekoopTzEeiNbjS8tMDfrUP8r
	b68oYiXuZmd6l3WFw18Qy2jnV/xugXI8pyFcNPBffqUwuV5gKQV6Xb+g1vRmugWZ/k6GSUjPlLg
	ZfRc4ds6KJSWEgpsKaL4gZ3sBADzAMUhZcOosHBuMfTHETjkS+1DkCdCpnzMU33YgNT+cZyAJ6w
	z13vAPQRnlFti1aM7X8Lu1PErYdYCTmpo7nrhUjimyx+xH7T26BYLZczAD1F0pmcsgjlc7W5lo0
	xnPi1md8RTmzpG48cBAGQ44TYJjplSDdtHQQJf7L7OIQOI3MiNukzk21W7aLZRfJH56Yu2+daHj
	+48sdkZ3TwBXFO3zFrLUVTPRj7KBW9YhHVzaLtFGy3R5l3BmEjfiJC7sAh78r04DmAc69gvQVQX
	epz7wvqktf/4rK0oGW7FDFrVm4pL+cLMFq5oedcR3zJaDogaN/K+wMnl2SPAMqPqFohdCo+UBc+
	R+kSdxC1Q4Haz3qGAanoH6UNrffm5nzDES11hXQkckTOufityq3mDA==
X-Received: by 2002:a05:7300:53d1:b0:38a:41c3:a969 with SMTP id 5a478bee46e88-38a542fbcbemr3523724eec.19.1797429028103;
        Wed, 16 Dec 2026 05:50:28 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm11785499eec.24.2026.12.16.05.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:50:27 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	ipsec@lists.linux.dev
Subject: [PATCH net v3 1/5] net: core: wait for late dst device RCU readers
Date: Wed, 16 Dec 2026 21:50:13 +0800
Message-ID: <20261216135017.742-2-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216135017.742-1-n0ps1edzz@gmail.com>
References: <20261216135017.742-1-n0ps1edzz@gmail.com>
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

Route flushing replaces each dst device pointer with the blackhole device
and drops the old device reference.  Readers which started before that
replacement can still be using the old pointer when
netdev_wait_allrefs_any() observes the unregistering device's final
reference.

Wait for those readers after the reference count reaches one and before
removing the device from the todo list.  Recheck the reference count
because a reference can be acquired while the grace period runs.

This placement addresses the v2 review: the earlier grace period ran before
the final dst callbacks and therefore could not cover these readers.

OpenAI Codex analyzed the public v2 feedback and helped prepare this v3
revision.  The author directed that their DCO sign-off be added.

The five-patch series builds in a W=1 kernel.  A targeted QEMU test passed
100 iterations of IPv4, IPv6, XFRM, and device-unregister churn paths.

Fixes: ca6854799069 ("ipv4: Batch rt_flush_dev() in netdev_run_todo().")
Fixes: f12d2907992d ("ipv6: Batch rt6_uncached_list_flush_dev() in netdev_run_todo().")
Link: https://lore-kernel.gnuweeb.org/netdev/179584815675.3135.5910244068046256837@kernel.org/
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
 net/core/dev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 4697b81..7c40554 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -12064,6 +12064,9 @@ void netdev_run_todo(void)
 		struct net *net;
 
 		dev = netdev_wait_allrefs_any(&list);
+		synchronize_net();
+		if (unlikely(netdev_refcnt_read(dev) != 1))
+			continue;
 		list_del(&dev->todo_list);
 		net = dev_net(dev);
 
-- 
2.56.1.windows.1

