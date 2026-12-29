Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528822;
	b=zzKJ9O1QuEXGnT9rLSzoHIjwMEKx6DMtGtCOEM9lBvw2Nnef2vLFWez9msoMi47MIZc/
	 yuIPn80xJppGpAY7M59+lFGHIeGWl1i4t+Uy3yABbJkpuNH13APHKGp4I8sN6Uimn7dFL
	 IKmlMGioDqun9oXvXXnRuq0at25JSgNescYKCt15MX8JhAn3BN2kNAsRysmUOx/jPkqv0
	 XOyu50VfMBYlvCMxVWTzR+C+gDX/XSX3vDqIej+CHWzKfyelMH6QuuGYqZZB/KDO1fZNH
	 ZkZ6KRPg909YWFkqL4KROBiO6odwLTWr6710HuoCqT5ixmfoVAZGQa7z0/Qge+utUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
	b=qVKT0aoKg7WH5f+K9j6Y/G2tJJtnCKztWdUsnsIwVb9dEJmCa8wtyBImhVrHuENq/bs0
	 WoWaEvwPa8tqQ7F6nYLMJidRS0llG0sNbNTL/inezHDAJl6+juMuvOBu72E08+wFZJOVJ
	 jUz0Q4qMXXoOaJCwaIcVoGQbS0oMXLzeGPFvwnsXyyLQUwF6IDqd7twWoSnyLFU8e5Y1Q
	 XGE1mVWoGNOvU55marTV5/VmkzZ/suoN3K7GoHcZ8jzvxGG3V8Vf+8uhiG1pS8LoWzl3C
	 br1Z9b3j02QbwMqxupcCNWHaY3vRJcJ4pwV2fvoskh+j72AQkb4j5XXLsdnI1xG2b9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RW/DPTb3";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7985606A31F
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7985606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RW/DPTb3
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1828801a12.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528821; x=1799133621; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
        b=RW/DPTb3YQTogPFVPOzD+HYWc1PEPfOJ37qOIhW023biUKBMm11Yws1O8Y96R1S+Ji
         LNN2HxpUMMyibUzMVlMaayf6nfr+los0WLHGHlcJB1ibmmlRVw14hHIfErMt1j3fh9FM
         BPX05TD6IVD7FF2oc7obft3U4LS3Eta+mA9wV/Xa+87k9C4USRp5r5rBV/iT5nJE3ZUA
         z1gANBaUKn5aivU7wiLzypSDGJmHRk8IDPm99hJO87Kozn9CLybNdKxSV78rGoTYqYid
         2+hpUZfukgxIhuYi79L+qTV7644DSHiqcgCoNqxUr3XdbKA6JSbqlhsvm6qp6T/pR7KC
         2IEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528821; x=1799133621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jARmOCwArQxZdlepndtTsDDmCpBTnslIp9usDroew0=;
        b=GbJiugEnuq9WRZymoSWXSNrAMI3agO7PeqKfHV8JKnOT5pnnZ9holpExaKhku6/DwR
         GpfUExzWfdtB9aZrfc5xdyg+2cJXCZFDOA/JT7U53E3qoeD6JOptvEl5w+xBI3ghMmvO
         5c/st+aRiYXP+DZKCTnX6DFf9q4Ku7PEEhNKJMhv7kdWOwwVXu7jrBXreRw8lGAX8rdF
         EFfWyl6ZhVmNs2YYaWU1e3vXeW6fMx6C5xhIbcrS87TI2KeZYcENf9grGWDtOfnhmvxw
         Bry25GRKougIxhqZmEuRQmxTXobp8omCDrIURX2m8uuCtev5JddlDQgK7erqS3YGhHKP
         T7ww==
X-Forwarded-Encrypted: i=1; AL+hErGDlAgNkE7yfcTDH6noFeP+nwiHnPcBgHVNzb9WDp6ssyAiih3HGkP4cucBeDibdNfpskQa+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uG428E5FQj39U0eZExORAtI8lwog29AEdicFEKo6vyDpUdvat0P
	a/7EHL7eLSvkvD4KJRybk5WhY3lb5POkwb48apvNH5mJN1DAcI0xhU5aB8fyBA==
X-Gm-Gg: AZFdTZd4ipVJQF7Glv3tBnhYScYKsbRNarFe7dUkKedujHym8vnbHCTSHgwjeek6SMO
	l0/6KT/STWtdcu5j84SRJojMLdSr7ZM7LdWFpXEmdEFDR6EM/6f5MP19O6cQ3tIBThRmUpPkPKM
	FGvMDidV4Q2YbSk7TPm6AZYbAtzgVugEu5MoWoaJP/AE5w3LOrHlHuC0hW1VX4L7C0kd2Rupgnf
	UlINV2jFHr5Yqwmg/CFg/lzrKBVwYk0sfuTkyJD+8uyXOaUJ6CfXEEpBAi/l/ZiVXvBeaMi90oo
	p/TxikzPiAjb0OuMutf2by7mMpdgQRKSkMS5GD81OCc9NBZum3c3b3hfrPsT0n93HfvL5tsbsa0
	3I+R+Wrobx/EM27XESMXIXOj9sWwMlXL+B34aEJeSa/OYci7AV7UO+OZ77D66Tucerkvbw5jQkT
	NhqwwzyMoHINipT8uDxMfbunO+daeWMAujdOxNI1crGPNSU5Wx0lfohcMLzpjGAE0GiaOLWntZx
	Pw0SmQySI4/cuuVIDKm6YgWHi3R76XQdXHRBOal/hD0tGfeLdRe4tBXnxfGUuVwdPXMetHf8R4+
	TL/SHDX/jPkT3mjnKEqWyCzl5QjGUnH0l6ihSDa1+pUrBPn7GvNAIC/ev+CeZZbNXQ==
X-Received: by 2002:a17:90b:2745:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3bbbb6bc28fmr17144069a91.28.1798528821125;
        Mon, 28 Dec 2026 23:20:21 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:20 -0800 (PST)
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
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>
Subject: [PATCH ipsec 0/5] xfrm: fix use-after-free of devices and the netns while packets wait
Date: Tue, 29 Dec 2026 16:20:08 +0900
Message-ID: <20261229072014.142-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

Packets can wait in several places of xfrm: in the output queue, the reorder
window and the reassembly of IPTFS, or in the crypto layer if the algorithm
is asynchronous. Some of these places keep a pointer to a device, a tunnel
or the netns without a reference. It can be gone when the packet goes on,
and the freed memory is used. An unprivileged user can trigger all of this
in a user and network namespace. For patches 4 and 5, the crypto has to be
asynchronous, for patches 1 to 3 it does not.

Patch 1: IPTFS output, the input device of queued packets.

Patch 2: IPTFS input, the device of a partly received inner packet.

Patch 3: IPTFS input, the tunnel of packets that VTI received.

Patch 4: crypto on output, the netns and the input device.

Patch 5: crypto on input, the tunnel of packets that VTI received. This was
reported in May by Zhenghang Xiao, but not fixed.

These patches are related, but do not cover the same places:

 - "xfrm: iptfs: fix KASAN use-after-free read of a saved skb's device"
   (Piyus Kedia) for skb->dev in the IPTFS reorder window.
 - "xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto" (Atharva
   Vartak) for output packets that take the xfrm_dev_resume() path. Patch 4
   covers the others. It touches the same functions, so one of the two
   needs a small rebase.

By reading, the policy hold queue (xdst_queue_output()) also keeps the
input device without a reference. It is only used if an administrator sets
net.core.xfrm_larval_drop to 0. It is not part of this series.

The reproducers are not posted here, I send them to the maintainers
separately.

The bugs were found, and the fixes were written, with the help of an AI
assistant (Claude).

Minjun Choi (5):
  xfrm: iptfs: drop the input device of queued packets
  xfrm: iptfs: don't keep the device of a partly received packet
  xfrm: don't receive IPTFS packets through a VTI tunnel
  xfrm: hold the netns and the input device during async crypto on
    output
  xfrm: hold the VTI device during async crypto on input

 include/net/xfrm.h     | 30 +++++++++++++++++++++++++-
 net/ipv4/ah4.c         | 25 ++++++++++++++++++++-
 net/ipv4/esp4.c        | 34 ++++++++++++++++++++++++++++-
 net/ipv6/ah6.c         | 25 ++++++++++++++++++++-
 net/ipv6/esp6.c        | 34 ++++++++++++++++++++++++++++-
 net/xfrm/xfrm_input.c  | 49 ++++++++++++++++++++++++++++++++++++------
 net/xfrm/xfrm_ipcomp.c | 16 ++++++++++++++
 net/xfrm/xfrm_iptfs.c  | 13 ++++++++++-
 8 files changed, 213 insertions(+), 13 deletions(-)

-- 
2.43.0

