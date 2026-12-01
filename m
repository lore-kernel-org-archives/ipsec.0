Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094861;
	b=YGgfGYZXXawefhKLltysoXqmsPIP9nwzMM6Lzk1kVFXCs1yDIw0mjxgI/wukB/wPq5+5
	 4JUH1rx8iFHUu8USq1z4QnSgjBDU3vw0ZnmbjFEg15NrKGalycWeoE6pZIIpNYUYjc2TA
	 pZckDu0RAIbdXbCYBFhvy90u5TnnuP795G4bTz9bmtpdt2yxEssqVLItsQqXB5Rb5uqvI
	 FLLfPgDxzsveDSKDJFtf4hnH/nj7msI4zmc8qxI/iXTmaQfn3j1ZusmCF/q0KulYQtE8S
	 3JQGddEt7zfsiuKSDxhRqHK1gYvx5uJlzUd7jzNMBP8qc5kie+BXfDyIvAbmymQDNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
	b=za4KOGp6JktVZFC7B1O77XRC7DwRfI8Q75H3gCzKYeWmzXqTDMbMNqnuAtM7jKV7r+kv
	 aZTNboxRBmstvB3wxO7fcqMdR/yQfL8KbKF6kR1z9IGY467RmOoOAbGsUHoBkKPDxN/zY
	 JdZvfVMhdviO7JqDlENyVAwDmCfuSZtAjAgM/nEfFClTe6Eu180XIbhyt0aOvvpLnDB9X
	 zTBSVlxqsobRBK5IYE2jv9oiB5AVmshqdtOpD9Fe1S9WIykySOoY2/f2hOHilNC7edcq9
	 HjI8SyUSSUPkPe8RS8voutt8gkr2dGclIaPBPQEpCA/CeEZVhXNT17jjNVtvK31JzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agh5Xnsd;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5A6606A320
	for <ipsec@lists.linux.dev>; Tue,  1 Dec 2026 03:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA5A6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agh5Xnsd
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f09190e85fso11504015ad.3
        for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 19:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094860; x=1796699660; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
        b=agh5XnsdLFPP7vV8UacvJyEwq2Jtw37Ht9Kx7v9f2R+YzKXAlCZ6YEQCvylFCJPoUk
         dQ0KSrwpC1+Gfo41Cj2QJ/TZ6nv/M/hJfj6fghBFdS1fXql+aj2oLjpCJH/3ptk2/LA4
         C+3VLFKWqeqig/nKu70tfid14PAf6yTb0Sl4N8inRLzJSTQU1Cyz0V1TAeE+ZnwsHYJc
         5UnoKsTEvrmo2HkbsJNK+VHgGcTAi8JAxpIfuUFecmQSIsNDMdxM2pZFg3azmkBGOC4f
         NFqoikvaKB3Z4j2S9b85C4t1HDmDnz2Ls0o65vMlXDMONsap+cs17JZgEls9bebmhTh8
         i3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094860; x=1796699660;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jDjeRx/tS9HUJ3rgUrN4lgIQCx5uvXc77+rQF4wsEFw=;
        b=rLanh8qo27WGj1eB6xILVMndwV05MkKWDXRbrQrHthvItvtvD6d00p9ChcHLyd/4Ap
         ABW+IJZuZgNEi/d8Y+vUU3i7OhXaSyfX9dKU1h1/XZLo1H/v8nuo3l1zF9ZZxUkSASJ+
         xi3kc2HstkxlIYlRuiw28Xfos3H4ZoLrNKVmyuqFTfbGZhcPevl4u+HT4nz3uQ/GuySS
         veZ0dXJfZOE7L/B/h/tzHNbMe7lS7p6hJQ+Ev0UxUtrMDxnqFZYh5UtpbzNGTs1PDlDC
         hW1nbw/LCBeJ8Fx05FY0F4x9HBzFZMDnS5sRUaSiaAnqXsZmqc4emgXNA7V2oJ5+TFko
         OAXA==
X-Forwarded-Encrypted: i=1; AL+hErGqvbVXDic9RgmwzMdCp2ZGOLZ9nFNMSkCtco632Ffqg8prYfyyD1mdTqTKvjUhN5o5ATp5Zg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+E62/Pd1AfxRatH3A1I7qsti4ajEjHRi+Lg12N4iURkMxVHG3f
	+RghMEHbdTPc+5VpS8RYds9nrrlvbOOMjXEgio5hPSESdJFcX5m4RLEb
X-Gm-Gg: AZFdTZe6ykRPrjC7yHwModJnIdfh0KnfNmhWJdTnXI57wCLkbG5f4JwO4ydmxuHcgqB
	js0MA7H6GCi1gip0WXvClSu+Ac1lXOBbmDEO2+dV8VNIJKOw+m/6Oxm1laK1usXcOtCOq5iRHM+
	o0xfSLDKJd9669EErHF9g3Y0gEnQMLTEA9Tv2108PiXsyRomDGaNUTRC8hZjqFHKf/vXuGTy/46
	bgk/TXVdOYnFoAGgt5QKSTdmZowN/OobTlQik64YvKe9WGNXtU21KdzzT5UJq2JNLOgPedRfom7
	wdWOWRqnYTs2/XfXijYISyzf5FSdFa41dLtO8/9aid13wstj2vcrJTh6/30YkvAWWf4MnOfmBbE
	jonWeDoW/SlD5YN6SurfAZbjz0XwxueDyaPUet6oTeqFenWiIJ971K62Sz4B9DCgksvg7aZuekI
	FmZPLQjPHBteKzfQsMyKFuAfAMFcYGTDrN0/7uKz1myVhnXrUPot11Pj3TACjNJv9q95f7vE87V
	se+PnCkdDKgEycjPdcbnw+1Q+9GJ4OwUlnYoe8wX/27UNm6oCAMMu4Y0TV3CbSbx/qIXratl/vx
	n+Ue+K3AFBF10+cXIn3STxLBH37UW3QoCUlhzVW31mFsTx6wkQ==
X-Received: by 2002:a17:902:f70f:b0:2f0:3956:3a67 with SMTP id d9443c01a7336-2f03f113631mr587044435ad.1.1796094859977;
        Mon, 30 Nov 2026 19:14:19 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a74sm177594405ad.12.2026.11.30.19.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:14:19 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [BUG] espintcp: slab UAF in espintcp_tx_work after espintcp_close
Date: Tue,  1 Dec 2026 03:14:15 +0000
Message-ID: <20261201031415.194-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

I am reporting a slab use-after-free in espintcp_tx_work(). A TCP socket
with the "espintcp" ULP can be closed while an ACK still schedules
ctx->work after cancel_work_sync() in espintcp_close(), and
espintcp_destruct() frees the context before the worker runs.

Summary
=======

espintcp_write_space() calls schedule_work(&ctx->work). espintcp_close()
waits with cancel_work_sync() and then tcp_close() frees the context from
espintcp_destruct(). cancel_work_sync() does not block later schedule_work()
calls.

On 6.6, a write-space callback from tcp_check_space() (for example while
ksoftirqd processes an inbound segment right after cancel_work_sync()
returns) can queue espintcp_tx_work() again. The worker then reads
ctx->tx_running at espintcp.c:415 on freed kmalloc memory.

Affected
========

- Originally observed: Linux 6.6.158 KASAN
- Still vulnerable in source: 6.6.163, 6.1.193, 5.15.226
  (cancel_work_sync in espintcp_close; no disable_work_sync)
- Fixed in mainline: e1512c1db9e8 "espintcp: Fix race condition in
  espintcp_close()" (disable_work_sync); present on 7.4-rc5, 6.18.65,
  6.12.119
- Config: CONFIG_INET_ESPINTCP=y, CONFIG_KASAN=y
- Files: net/xfrm/espintcp.c

Crash excerpt (campaign, Linux 6.6.158)
=======================================

BUG: KASAN: slab-use-after-free in espintcp_tx_work+0x9f/0xb0
Read of size 1 by task kworker/1:1
Workqueue: events espintcp_tx_work
Allocated: espintcp_init_sk via tcp_set_ulp
Freed: espintcp_destruct during tcp_close / do_exit
Last work creation: espintcp_write_space from tcp_check_space in
tcp_rcv_established on ksoftirqd

A self-contained Docker/QEMU PoC attaches TCP_ULP "espintcp" on loopback,
keeps the peer sending while the client closes, and stresses the race. I can
send the package or test a backport of e1512c1db9e8.

Thanks,
Yu Junzhe
FuzzAnything <fuzzanything@gmail.com>
